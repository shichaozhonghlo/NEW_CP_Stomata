import pandas as pd
import numpy as np
from scipy.spatial import KDTree

data = pd.read_csv('E:/2025 Work Priorities/19-doctoral dissertation/01-data/07-phenotype_quality control/guard cell_original data111.csv')

pore_data = data[data['Class Name'] == 'pore'].copy()
stomata_data = data[data['Class Name'] == 'stomata'].copy()

result_columns = [
    'xihao_pore', 'Sample Name_pore', 'Class Name_pore', 'ID_pore',
    'Major_Axis_pore', 'Minor_Axis_pore',
    'Ellipse_Area_pore', 'Ellipse_Perimeter_pore',
    'Angle_2(degrees)_pore', 'Centroid X_pore', 'Centroid Y_pore',
    'xihao_stomata', 'Sample Name_stomata', 'Class Name_stomata', 'ID_stomata',
    'Major_Axis_stomata', 'Minor_Axis_stomata',
    'Ellipse_Area_stomata', 'Ellipse_Perimeter_stomata',
    'Angle_2(degrees)_stomata', 'Centroid X_stomata', 'Centroid Y_stomata'
]

matched_pairs = []
unmatched_stomata_records = []

sample_names = data['Sample Name'].unique()

for sample_name in sample_names:
    sample_pore = pore_data[pore_data['Sample Name'] == sample_name]
    sample_stomata = stomata_data[stomata_data['Sample Name'] == sample_name]

    if len(sample_stomata) == 0:
        continue

    if len(sample_pore) == 0:
        for _, stomata_row in sample_stomata.iterrows():

            unmatched_record = [
                np.nan, np.nan, np.nan, np.nan, 
                np.nan, np.nan, np.nan, np.nan, np.nan, np.nan, np.nan,
                stomata_row['xihao'], stomata_row['Sample Name'], stomata_row['Class Name'], stomata_row['ID'],
                stomata_row['Major_Axis'], stomata_row['Minor_Axis'],
                stomata_row['Ellipse_Area'], stomata_row['Ellipse_Perimeter'],
                stomata_row['Angle_2(degrees)'], stomata_row['Centroid X'], stomata_row['Centroid Y']
            ]
            unmatched_stomata_records.append(unmatched_record)
            print(f"stomata: Sample {sample_name}, Stomata ID {stomata_row['ID']}")
        continue

    stomata_points = sample_stomata[['Centroid X', 'Centroid Y']].values
    pore_points = sample_pore[['Centroid X', 'Centroid Y']].values

    tree = KDTree(stomata_points)

    distances, indices = tree.query(pore_points, k=1)

    matched_stomata_indices = set()

    for i, (pore_idx, stomata_idx) in enumerate(zip(sample_pore.index, indices)):
        distance = distances[i]

        if distance <= 2.828:  
            pore_row = sample_pore.loc[pore_idx]
            stomata_row = sample_stomata.iloc[stomata_idx]

            dx = abs(pore_row['Centroid X'] - stomata_row['Centroid X'])
            dy = abs(pore_row['Centroid Y'] - stomata_row['Centroid Y'])

            if dx <= 2.5 and dy <= 2.5:
                matched_pair = [
                    pore_row['xihao'], pore_row['Sample Name'], pore_row['Class Name'], pore_row['ID'],
                    pore_row['Major_Axis'], pore_row['Minor_Axis'],
                    pore_row['Ellipse_Area'], pore_row['Ellipse_Perimeter'],
                    pore_row['Angle_2(degrees)'], pore_row['Centroid X'], pore_row['Centroid Y'],
                    stomata_row['xihao'], stomata_row['Sample Name'], stomata_row['Class Name'], stomata_row['ID'],
                    stomata_row['Major_Axis'], stomata_row['Minor_Axis'],
                    stomata_row['Ellipse_Area'], stomata_row['Ellipse_Perimeter'],
                    stomata_row['Angle_2(degrees)'], stomata_row['Centroid X'], stomata_row['Centroid Y']
                ]

                matched_pairs.append(matched_pair)
                matched_stomata_indices.add(stomata_idx)
                print(f"OK: Sample {sample_name}, Pore ID {pore_row['ID']} -> Stomata ID {stomata_row['ID']}")

all_records = matched_pairs + unmatched_stomata_records

if all_records:
    result_df = pd.DataFrame(all_records, columns=result_columns)
    result_df.to_csv('E:/2025 Work Priorities/01-data/07-phenotype_quality control/all_matched_pore_stomata111.csv', index=False,
                     encoding='utf-8-sig')
else:
    print("no record")