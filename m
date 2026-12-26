Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.1.4
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798269463;
	b=H3hcy+1pnJwia82ZOygSOkQ/mxvZa5XwPBr/q/RLtZt9jSeabWQ1H7TAcm4VvWeT3J+Q
	 HSE7PL4uzVldV8JyQBwq8h56hse4YWyVm0TfPn8JH1PgULRsS/p+GO4ELpeSvAzoGqr4D
	 V0HbKrae2pzpxwoy9/clvntnrYGSQwEMR3u959q584n7C0iqMJlIHal3gAZR6CxWkpiqg
	 AKTvQ+h/h+7mmGnKThtdUh94eVgP8iEqtpjI8WMnSWJpmyieBOUrG8hiiLxOj8hv35nWz
	 KrAE538jzDobCg6KKNSTY8HWd79uFsLe/nFE5ec0CxciS96SmQUTTPI+KgKKuihuQRQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798269463;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=E3MbVfMaz+N14inZL6rwYhoafKd0tMRolr2irpyzE78=;
	b=K0BbvwDkpCXN3i2hGgksKDZsxFDpJOb2btKhS8zfc1wGKZe4M7HVokjbJnByQ5VhBtvt
	 LNoGZKX6R4rD7MXWMw/OHOy5f2Dd3uRo3qMJQ4YQRSHPsspJfQHf7N8RTBf5IaUEVApuK
	 9AklKZwUhwUW+FvGGcmOdWv5blEb8ygfmqWMkbOwzEcNMTo44L3kXvhLF1SEzkppK8UYH
	 QifvkYHxoTmpKV/sOGxjaiQKVQYbp8xNpP14RYsCOWFxbzYxY/6RIjJDWw2vMb5tQBMTt
	 pWx8YC/K16DBbxaNKKHLVNekR/RZXCg6OzFLFaBwEVQMMPPbCnS6KiIdrIiMG4+oe1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=WySmvrPb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.1.4
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazolkn19011004.outbound.protection.outlook.com [52.103.1.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96CA2606A31A;
	Sat, 26 Dec 2026 07:17:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96CA2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=WySmvrPb
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KkKNLB8KcvucuJaY+vDbbH1HmvCs8ARUbxtpvekDIPXxQAB0hfOtM3VMBMXioxZi8JA4lptw07xWC024qv9LsN6aKzE0w6TDMMqciu0LuuWe3hpFTQWolum96ypfJ9rdBgLr1N17cKB/tA2HEJkG+Wt81CWWrKOod8D0XS9TCxZFTDRqN0/XzBVe7ravDnYYqnHMb4/DGkcu+blPlX4r6aoOtdyPPccWtlfudYevKmcO2v/CzrHJ3Jh6KGZjmoUgp+SO9wZ2ojCe+55HOEyU020ntcBL7KCtN2VUPssW379x2JwMOfS/lmlYODHrX3xowkENfpdnCaP+P+/zWw1kUA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=E3MbVfMaz+N14inZL6rwYhoafKd0tMRolr2irpyzE78=;
 b=imzIaIX/QLIa8CKi5eP+w9XWfPdycQmg5mWZoQOZEa95w0ZggBHzO3FzfEuWJkJLqcxyUPuekT+p/TnLdiF+wpkF56CI6F3WgYTc3v0keGwerxVoDbgHtjp1gVDZ7KDXNl7USfLe7f9HZ+lIsQo4C3BVfXWmBAvwXN6fN7QvYiqEOAc+opV0whY/CL8POHRBrpXGIUh3GN9mVWRWYdzcFBTaA0h9v2vpifeZBtf7ZohtRsB++n9z4AZx/3VhUKrUo0V7BiFcVzJTTOrf3zYBiDHreamYkbi9p054FFNwyI2TdxvoLhZlaKHeFbELEFQfmSjE5GPnrcixXYDblt6Z+g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=E3MbVfMaz+N14inZL6rwYhoafKd0tMRolr2irpyzE78=;
 b=WySmvrPbA945reocMlH6lvnP+DWgcKqCZgz5GJ2Xl/8HmUquJv0R+UU0JP4tps7BrO9sSyqCQjOYuT70CeG39DPvws9hRWQvJM4/YxqJumgM606R9PFJ384VNVMXiHZ4UckmRNubw0knOiwg7T8Nri1FSMRBtvSwFlWTY0BFaoQrLNuQwkVf88Kr9sAsxjCjFXOSjRz9J2gzoNyGBDA/H/+50JqVZFukT9ipSLosRbCn2ewxPiSH68Fd84pGo8LWWe/9CjJItoMRGVdr0bW6c6slYGZkP0P1k0kRiKUj1iqZXJfLIRNew5GO6k/Tu0jdFZhuUIttWlqh2x7VvUadSA==
Received: from LV5PR84MB4026.NAMPRD84.PROD.OUTLOOK.COM (2603:10b6:408:2fb::15)
 by LV8PR84MB3771.NAMPRD84.PROD.OUTLOOK.COM (2603:10b6:408:1bd::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.13; Sat, 26 Dec
 2026 07:17:39 +0000
Received: from LV5PR84MB4026.NAMPRD84.PROD.OUTLOOK.COM
 ([fe80::9151:9e8:f98a:99e5]) by LV5PR84MB4026.NAMPRD84.PROD.OUTLOOK.COM
 ([fe80::9151:9e8:f98a:99e5%4]) with mapi id 15.21.0755.011; Sat, 26 Dec 2026
 07:17:39 +0000
From: Perry Dale <techluddite@outlook.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Teguh Sobirin <teguh@sobir.in>,
	Aaron Kling <webgeek1234@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Perry Dale <techluddite@outlook.com>
Subject: [PATCH] arm64: dts: qcom: qcs8550-ayntec-common: Keep gpuss-0 GPU cooling map
Date: Fri, 25 Dec 2026 23:17:31 -0800
Message-ID:
 <LV5PR84MB4026C30959A93567A65D3C80A724A@LV5PR84MB4026.NAMPRD84.PROD.OUTLOOK.COM>
X-Mailer: git-send-email 2.56.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR03CA0168.namprd03.prod.outlook.com
 (2603:10b6:a03:338::23) To LV5PR84MB4026.NAMPRD84.PROD.OUTLOOK.COM
 (2603:10b6:408:2fb::15)
X-Microsoft-Original-Message-ID:
 <20261226071731.1668594-1-techluddite@outlook.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV5PR84MB4026:EE_|LV8PR84MB3771:EE_
X-MS-Office365-Filtering-Correlation-Id: 74f45903-2f5b-4669-244f-08df6320530f
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|15080799012|23021999003|24021099003|260925184616899003|25010399006|19110799012|8060799015|5072599009|5062599005|51005399006|261223233016899003|40105399003|440099028|3412199025|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?R4iJS+dWmbLFxGOB+PKQodzWw4EZohpCJNdeiEyoKT1aemnGDUJxjGiJ3f5Z?=
 =?us-ascii?Q?F3td1y9Haq1bJTBoBPU7bCZ5erbuU03VYrAvR1s+hOdDaK82dfMlj31fulsW?=
 =?us-ascii?Q?YN54udagYB09ECKJqKBLgLvaPGGoPQKX+1GuKMJVL+HYeux5e+WSXHFALexY?=
 =?us-ascii?Q?MxizvZF0ABWphYO+s2UJgR9krtAy7UDHVhjWJWKlwdSHtIYNOhGvnJF6kgp3?=
 =?us-ascii?Q?ZFih0vNonarCJq7SKyvAVK511OsWhtc+VtLCxxS5Gw46HHpDSgSU2QtUPlDl?=
 =?us-ascii?Q?GtafZ+ThXMJ31b3Nh+C+UIGKi52SIsnx6QivVypt5Hf4MBFWJ+k+m0HAfT/8?=
 =?us-ascii?Q?15wF95dRwLytP60kt8xRkQmH67KST+d7dL8H8WjyC4Wu7bKr2N53kllFPTLm?=
 =?us-ascii?Q?YeGi8qmnMJynvKwMn9qiVe6vkCHIERpxopfdRZi6GMrbbnvYmLKRg8NWOyaG?=
 =?us-ascii?Q?PkvMj6YqxWKKwB+se+ygYBYW0lAcTsfLhoXg98p73Tx8KEAIFojM9ddrUPb4?=
 =?us-ascii?Q?xSzo1v52k7hynN4xdG/aJI3sD7TOh7xWjW2XQK6BvO7ZcSrUg47KCB+8gkXG?=
 =?us-ascii?Q?Z+T8HNC6l6Y/Q6UbsDuJiWpWeNezPH4/fCbM7vf0JeNuWYKgK4v0Iyxed8nL?=
 =?us-ascii?Q?3ZlZPTsUpH80NQeNTV8JFMePVrm1DTDav/OK0HO51lHbq6ZJQk+iCpghAO/9?=
 =?us-ascii?Q?8lbKfPz734ws8X6OOOTXMPLRZsxoljQVU6bj/MfU9Flbh90qKuHMbVSSV4fB?=
 =?us-ascii?Q?/iFTfcYzbsJFMHJ31YfvgVwaErv4T8GD3uK/y9eP00zjmiqlyctWq8HtjW7U?=
 =?us-ascii?Q?yDO8E+NcU2fJlFYJyf6WYwiyfTwmxjmq73lNzguqWINlO0lRVH855RNacmb2?=
 =?us-ascii?Q?G9rjHOdiEL+yZK/yi+Z6Y/yQRpn2mtIJWJ5k6JgU+aX/Udff6Y2A+KCW3SnQ?=
 =?us-ascii?Q?HgZ6OH74Om+hai4Zfp6rzOcZdEXDRN5K7smXr+WdZ3ffojRq4EBo3l25E3+7?=
 =?us-ascii?Q?9axH?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?W0U2VMmxXMpZttMEUwqUvGqHSpY8BKcCEENrTU/DV6PnwGIK+/2+Bb94G97B?=
 =?us-ascii?Q?d4ykxUgGPupaowlxSH3UJv0CAmqefwfLz59g8nVERocbwj1cS6HI0jDloyGl?=
 =?us-ascii?Q?GM8FdN/yN19fXEHU4rlNUjV1ReKIiSViiDUMmv9nmvBID8SROYbqTfUxKiE0?=
 =?us-ascii?Q?PuKMLZDOsyhrdkpRJ/JQ56U9pLkKfunNnk91u6mq/xWOu062Sj37ZlH66eiU?=
 =?us-ascii?Q?7J9FxzT2QTPqLrQhUo1lqhdcWjrK07zWhja4O0iLLiWfNZ9OX/Zdn4zlw/N2?=
 =?us-ascii?Q?p83DNjFqx6sMecdkF1SQhoxn9Q+1xXbVwN3hmF0m9KQDGmw0r/NQXBjNoPX1?=
 =?us-ascii?Q?r9OXUib0LJtXJsXpNhVtDn2jZIU4Ug+RcWS5xVy/moymyxvN9xwoRJGy72/0?=
 =?us-ascii?Q?1r5qkybRX9kCQLqX5cMFXMYMpWkbrbPk94jdtAxXVzFqx7c+zfT2ZBZiIYLN?=
 =?us-ascii?Q?5SF7rlndfiw4tv2n1nVKuez3FPfPMNbj4OK8UIZ72iVqBywNWv3Nqh8yLIwP?=
 =?us-ascii?Q?Pb9e+OJUkdfFcBLSD/9fTrTS+1cCy0pjQIogR6cVobxWX98lRqdBzeEWBYXM?=
 =?us-ascii?Q?igi/QaYCVN0uRa/S1yQSd+7rfLgInBJfB0rYeFrTmuWIAnCR6TWC5TPOZaQj?=
 =?us-ascii?Q?BKVDkPpyIpFWf03lTtdhhoLLhM4LgvXxtURY3smJEm5kd62KEA+rMbZI+D+t?=
 =?us-ascii?Q?YzAEDEBR8njwCpTNqVwZF9b8iYTuB9UasIvjbgAOKuviZjiUXb27wn9R8E8u?=
 =?us-ascii?Q?bJrtJ+BSv8s3FuRPCuNnnswY8kynJcMoiOa+rZnMOS3r2OMMm/P6iq1MYmD0?=
 =?us-ascii?Q?BUF2IckWqjqfz/0ahnrCyJ9EF7EDVeGqD0SGjPIxWVcjWKxWzrWzoBIGU/cz?=
 =?us-ascii?Q?zocLjNLB+m5WAaVqnDSyIcTMYKUsVH6HsIRriEA7YdXhaXtcsl84CUi5cPZa?=
 =?us-ascii?Q?ajLAxObIAEqAysZrQH6oz1YepygE89QPOtzkL0nuR3zmFH2zGFs0x+w2TO2y?=
 =?us-ascii?Q?ByQA8ciL00G3c8t4fdqavBo8k5Yr/w9bSC3ppKsIx9CdIXrZ5qT9Ht51X0TO?=
 =?us-ascii?Q?G+oINYlfzLQ/jwXvkxQ8MlbWRpWhmDJJ/L713Oe3vylIS6glhrVCxBlZA9cW?=
 =?us-ascii?Q?/pNx7JSf1TpvqqxY1c/tmOXrqvoDxW26dpPnU6mayVipEXWMsjAg1kTwLjbp?=
 =?us-ascii?Q?YNXSxNYyNa6fa1eBrUdVka45j09YaPAhB/Uoydzw+SWg0zg6+Vsa/3AhmVfc?=
 =?us-ascii?Q?BYv/u+oDvnoBLlNzq4dCwdIEIM6udcn+G2V+0wnLcFIuaUWkOFbXpxjEp+R5?=
 =?us-ascii?Q?0gVxKSqpnLUGXLa891jgxDANHbZFyk8Ub5yKB67tMaT/n2xEoskpjtnNwI6Z?=
 =?us-ascii?Q?X6HvB2fJ1/rVdIslxQIxMAKc6EbV?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 74f45903-2f5b-4669-244f-08df6320530f
X-MS-Exchange-CrossTenant-AuthSource: LV5PR84MB4026.NAMPRD84.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 26 Dec 2026 07:17:39.6350
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR84MB3771

sm8550.dtsi defines cooling-maps/map0 in gpuss-0-thermal to bind the
85 C passive trip (gpu0_alert0) to the GPU cooling device.
qcs8550-ayntec-common.dtsi also names its first pwm_fan active cooling
map in gpuss-0-thermal "map0", so DTC merges the two nodes and
overwrites both the trip and cooling-device properties with the 50 C
pwm_fan map. That drops GPU passive frequency throttling on gpuss-0
across every board including qcs8550-ayntec-common.dtsi.

Rename the pwm_fan active cooling maps in gpuss-0-thermal to
map-active0 through map-active7 (matching the thermal-zones binding
pattern and existing Qualcomm board files such as
monaco-arduino-monza.dts), preserving sm8550.dtsi's map0 GPU passive
cooling entry alongside all eight fan steps.

Verified by compiling and decompiling all five DTBs that include
qcs8550-ayntec-common.dtsi (qcs8550-ayntec-odin2mini,
qcs8550-ayntec-odin2portal, qcs8550-ayntec-thor,
qcs8550-retroidpocket-nova, and qcs8550-retroidpocket-rp6). Before the
change, gpuss-0-thermal/cooling-maps contains only the eight pwm_fan
maps and drops the <&gpu> binding. After the change, map0 retains
<&gpu THERMAL_NO_LIMIT THERMAL_NO_LIMIT> on gpu0_alert0 alongside
map-active0 through map-active7.

Tool use: drafted with Gemini 4 Neon (Google), run in Antigravity CLI,
while reviewing mainline thermal-zone diffs for the AYN Odin 2 Portal.
The tool compared sm8550.dtsi and qcs8550-ayntec-common.dtsi, wrote the
node renames and this changelog, and ran dtc compile/decompile and
checkpatch checks across the affected DTBs.

Fixes: 60df2a3676cd ("arm64: dts: qcom: Add AYN QCS8550 Common")
Cc: stable@vger.kernel.org
Cc: Teguh Sobirin <teguh@sobir.in>
Cc: Aaron Kling <webgeek1234@gmail.com>
Signed-off-by: Perry Dale <techluddite@outlook.com>
---
 .../boot/dts/qcom/qcs8550-ayntec-common.dtsi     | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/qcs8550-ayntec-common.dtsi b/arch/arm64/boot/dts/qcom/qcs8550-ayntec-common.dtsi
index d567708f1024..6f17557b12e9 100644
--- a/arch/arm64/boot/dts/qcom/qcs8550-ayntec-common.dtsi
+++ b/arch/arm64/boot/dts/qcom/qcs8550-ayntec-common.dtsi
@@ -613,42 +613,42 @@ gpuss0_active7: gpu-active7 {
 			};
 
 			cooling-maps {
-				map0 {
+				map-active0 {
 					cooling-device = <&pwm_fan 0 1>;
 					trip = <&gpuss0_active0>;
 				};
 
-				map1 {
+				map-active1 {
 					cooling-device = <&pwm_fan 1 2>;
 					trip = <&gpuss0_active1>;
 				};
 
-				map2 {
+				map-active2 {
 					cooling-device = <&pwm_fan 2 3>;
 					trip = <&gpuss0_active2>;
 				};
 
-				map3 {
+				map-active3 {
 					cooling-device = <&pwm_fan 3 4>;
 					trip = <&gpuss0_active3>;
 				};
 
-				map4 {
+				map-active4 {
 					cooling-device = <&pwm_fan 4 5>;
 					trip = <&gpuss0_active4>;
 				};
 
-				map5 {
+				map-active5 {
 					cooling-device = <&pwm_fan 5 6>;
 					trip = <&gpuss0_active5>;
 				};
 
-				map6 {
+				map-active6 {
 					cooling-device = <&pwm_fan 6 7>;
 					trip = <&gpuss0_active6>;
 				};
 
-				map7 {
+				map-active7 {
 					cooling-device = <&pwm_fan 7 8>;
 					trip = <&gpuss0_active7>;
 				};
-- 
2.56.1

