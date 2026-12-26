import pandas as pd
import numpy as np
import math

data = pd.read_csv('I:/19-doctoral dissertation/01-data/07-phenotype_quality control/angle_transfer_h2.csv', encoding='gbk')  # 替换为实际文件路径

def classify_angle(angle):
    if (0 <= angle <= 30) or (150 <= angle <= 180):
        return 'parallel'
    elif 60 <= angle <= 120:
        return 'perpendicular'
    elif (30 < angle < 60) or (120 < angle < 150):
        return 'oblique'
    else:
        return 'unknown' 

def calculate_shannon_entropy(percentages):
    
    H = 0
    for category, p in percentages.items():
        if p > 0:
            H -= p * math.log(p)

    H_max = -math.log(1 / 3)

    H_normalized = H / H_max

    return H, H_normalized

data['angle_category'] = data['angle_end'].apply(classify_angle)

results = []

for sample_name, group in data.groupby('Sample Name'):
    category_counts = group['angle_category'].value_counts()
    total_count = len(group)

    percentages = {}
    for category in ['parallel', 'perpendicular', 'oblique']:
        if category in category_counts:
            percentages[category] = category_counts[category] / total_count
        else:
            percentages[category] = 0

    H, H_normalized = calculate_shannon_entropy(percentages)

    result = {
        'Sample Name': sample_name,
        'Total_Stomata': total_count,
        'Parallel_Count': category_counts.get('parallel', 0),
        'Perpendicular_Count': category_counts.get('perpendicular', 0),
        'Oblique_Count': category_counts.get('oblique', 0),
        'Parallel_Percent': percentages['parallel'] * 100,
        'Perpendicular_Percent': percentages['perpendicular'] * 100,
        'Oblique_Percent': percentages['oblique'] * 100,
        'Shannon_Entropy': H,
        'Normalized_Entropy': H_normalized
    }
    results.append(result)

results_df = pd.DataFrame(results)


def get_orderliness_rating(entropy):
    if entropy <= 0.20:
        return 'Highly Ordered'
    elif entropy <= 0.40:
        return 'Moderately Ordered'
    elif entropy <= 0.60:
        return 'Moderately Disordered'
    elif entropy <= 0.80:
        return 'Highly Disordered'
    else:
        return 'Extremely Disordered'


results_df['Orderliness_Rating'] = results_df['Normalized_Entropy'].apply(get_orderliness_rating)

print("=" * 80)
print(results_df.to_string(index=False))

results_df.to_csv('I:/19-doctoral dissertation/01-data/07-phenotype_quality control/stomatal_angle_entropy_analysis_h3.csv', index=False, encoding='utf-8-sig')
print(f"\n 'stomatal_angle_entropy_analysis.csv'")
