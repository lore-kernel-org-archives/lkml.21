Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.13.23
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798247265;
	b=3VUaJdPvEurf7uAq+hwQUGqx1L7i1JRLR5Uf+fvEaHAZBUO/m6gIoA2ShHKxrNz9nHOM
	 sb3cWDyzm5n95BrZtS/RYMZe8OPNPGPg9rQjoZatWTJ8OimRRBnT59RVX2nXd8taAHGfa
	 +lLGDKIZCa4I2DAKcqL3FYu0HPl8MEzcj0dPldJrnIINB8XYVU4KJj2cseIOE6eoKfMIp
	 ifRYSqQTHlV2QpHYafM+IQOFE3xlHIiMBlcFAQHN+rSu7FnNMs5BYkztAatagYs3vtS5U
	 2NqSEA8R6xmgcrCYHcOGb4tuzZR9/HAde4pSTbhY+5KrXcbNSyfNGvtH47dYIYogZIA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798247265;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SLBlob-MailProps:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=LBh1j3QLmKKkDvNkwWhCYjSTJW2y+7hEailfiEZhKKY=;
	b=H19gYVvTqXyQs3DT6Px6wsQL1vvzfohG02SB0M1MOCjdKQUtHq/c86K7ZP8NoZlgtK+E
	 hCGe2naig7RrIwxNDtHUQvAM40r1IezKbGn9qEE3if0E39YX8fJ9qNhkl5U1gceKouks5
	 YSlWym4+ZCf3Dvz7HbsvX/WdjWoLpDyh49QY2/6Ce2cZ0MuYw2MyGUT7ZvTzbZ2TGsoQK
	 Ab9Kqn1lGC3fY63DexgbLVm+x/ZSMpcR2ncP9hHCBgRkd3Qsqfs+zwfe+TS4wFsHaMJzi
	 kZgvsLL8nE19CjQ7N52j/fXZ0mQhL2fq0wKEwI1QU5ClVNoxBOCjoJJXZyK6kqLwoMg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=D6GLo6VH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.13.23
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazolkn19010023.outbound.protection.outlook.com [52.103.13.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9D23606A31A;
	Sat, 26 Dec 2026 01:07:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9D23606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=D6GLo6VH
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XIf41gqRnnUShut5Jgl4sBX+gre/dWcSGuOJZ9JSbUe1i+4awFE44Tx41tNhs3m035NGhjcHnQpwzsQCenyuFnIG0x5OzXTXDtC5y6OPBI8lJ6dIqfpPn2JZAgaBV7NdFyTD/aFwIjh/74ymoBZ5yVbGNEqarz9zVNRWKem7psOcKJqwgdqI8ijisf8g9ZE/pNmnjwbiHzajabFxe4UTfmWnyZhniEESCL7Qjp2a+kjcCPKcmWKy2m361IYgZni41TXozvh4oRGCq7mYFgbfN8uGlCzz81/Iw68UhD+lKAzZC0RUucvFvQC8elcs2JMgI/+2yFejt835HV21C4vDQA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LBh1j3QLmKKkDvNkwWhCYjSTJW2y+7hEailfiEZhKKY=;
 b=oRVsEIfxRMRADkJrKkMRXKGCu/MEGKolRyYdsV2ux7wIJiWe4mIu2OOsf3hkWoodyjNGb3WvEND1UvlSZqyFDFM69mFYs9uYvr/AJaSxryTpzWF5wEdrBPmY5MkeVaD/+VNqJJnIx8/FmjBpkEJvx9PgbFSm3RRyQ8hMPTA4EsetfeYfuM9wRpHPrnR/+zzrs3fL6jGczNg/xTTZcCMd+zKQczoRJyDKcY9q5QZ9g2KnpEsz1kIiERkvbAwYFA9d3TP5blwp53Blr0o2PLYVFR5hzxSBj0r+L0/f9lDx5cNXyOKPIrAoF45Gc4bzV/EA7ns3rwscldW8CBt/ClAWtQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LBh1j3QLmKKkDvNkwWhCYjSTJW2y+7hEailfiEZhKKY=;
 b=D6GLo6VHs9cITqdFVOMbcRdQpqnLoyNXZDZtSx5umtxX8YyIoZwmv8M4Wkt9jHi3CceiRzR2iQ8H+Xcg5kWKytTXXKMMLH5BlDB8pi6/X0q6OQn8ddhgmoaX976T6dPLYq7sR1dzivnNnbb3loZuFgmAW+cCDy76rp/STscrP4MXnyPXs3Z2vsOdNjvFx2Sol0BSgo9feLaUurn5+eeAP254rUIy5RqdPpDIGorb5ULpbVjoTeVYgba8VD72VI23aDaSe+Rx9//NGAJgBI8l9iNuWikwgkHTJIAGoM7q5enTfwEiJlOEtx8QmvTnBXo9bHUKghJ4fLtOMuvyLxESvA==
Received: from LV5PR84MB4026.NAMPRD84.PROD.OUTLOOK.COM (2603:10b6:408:2fb::15)
 by LV8PR84MB3750.NAMPRD84.PROD.OUTLOOK.COM (2603:10b6:408:204::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Sat, 26 Dec
 2026 01:07:42 +0000
Received: from LV5PR84MB4026.NAMPRD84.PROD.OUTLOOK.COM
 ([fe80::9151:9e8:f98a:99e5]) by LV5PR84MB4026.NAMPRD84.PROD.OUTLOOK.COM
 ([fe80::9151:9e8:f98a:99e5%4]) with mapi id 15.21.0755.011; Sat, 26 Dec 2026
 01:07:42 +0000
From: Perry Dale <techluddite@outlook.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Teguh Sobirin <teguh@sobir.in>,
	Aaron Kling <webgeek1234@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Perry Dale <techluddite@outlook.com>
Subject: [PATCH] arm64: dts: qcom: qcs8550-ayntec-odin2portal: Drop touchscreen pre-rotation
Date: Fri, 25 Dec 2026 17:07:34 -0800
Message-ID:
 <LV5PR84MB4026E59F60C5868BF643E485A724A@LV5PR84MB4026.NAMPRD84.PROD.OUTLOOK.COM>
X-Mailer: git-send-email 2.56.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BY1P220CA0016.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:a03:5c3::13) To LV5PR84MB4026.NAMPRD84.PROD.OUTLOOK.COM
 (2603:10b6:408:2fb::15)
X-Microsoft-Original-Message-ID:
 <20261226010734.1137146-1-techluddite@outlook.com>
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
X-MS-TrafficTypeDiagnostic: LV5PR84MB4026:EE_|LV8PR84MB3750:EE_
X-MS-Office365-Filtering-Correlation-Id: f9801c1c-44f6-402d-35b0-08df62eca46c
X-MS-Exchange-SLBlob-MailProps:
	Cq7lScuPrnrlC5lHdFGci+YUsdS3F/CIYZGoNGuy8mpqBdYmNM9mGeO9I3EyhyEBc7NqxQQTMDyo6ZfR9CmH9m5Pn73PEZl/cG0UPklNu+Ep33ECvNZO85ttVI1WLEHkvV2eUdHm667XU9GcLX3lxeCYAd5VCchM7cKFp5e24SGPgIi3ubf1rTsOKGm3c1Gwr0q/rYIBl7heBty3T/YWqnoq86FxdSBfOPbGmwnTgPVH7OGVjLGLGrNiwNKFZ8S35GUPfTSg7wUXExSSSvGSaz9Q9mpSNSvJxGWt5O1SL3yCJoq4+QcIaj1jqcTTXBFGlPtr3eq8tHTXeoupYXQfxEWyZXfOHns/MrTvsT/FcrwJjn1pl9gOLj7RcjMnkxqJK1CtrtcZnF+uwI9qXSQDRtJDISCLCIIlbkC2mgg+lVAt5td79KOu+dbc55DmQbPOFYyJbJGdMIeb0atxZ7i8k1fz0wdEtRyuF/RQb4CZ/3RPvLsguTsi3jEn471ADswYbwohB3sXhpiJ0XUsUte2IAcoPJ6sIw1enQw+1EIZ/smtF0Wpx5cctkdzDz5sPCKDIsOYhVwp5Z24c2F2337RfzzF9y/gmqBeNe5fPxR21U416gO1NeMR+7JXaaCFYux1WBmYvLZPPKLyuDpcnYkQMNfmrL4E3KB4eiY+GXAc4f12As/utk+lgFhE7NcqqunOrNqsnxvkkwtWNFlS1Wq/GiypqzMSZUwJ5n/ERDoDkylakFI9FpmOFf4G7U9/q5zlBqVmPSuTPZc=
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|5072599009|15080799012|19110799012|5062599005|23021999003|24021099003|8060799015|25010399006|16041099003|4140399003|261223233016899003|260925184616899003|3412199025|440099028|40105399003|53005399003|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?TQ7i743nm01vliALeASGkLL2B97HldOpwg/gK6HaOwhzK7xVz3NQHpXN+mS1?=
 =?us-ascii?Q?LvagOms/8q8wue3M+ytdGaNgcClfXDwqDB5UeKfdX1qumbXqk6RFeXk/N81x?=
 =?us-ascii?Q?wA2QN29loEG96v3iedp0034RC1WXIlFNYPzyCghc3wnJHwGydtiCh51waESr?=
 =?us-ascii?Q?oTpTkKh7Rz0RSPVtwciNmG+w4L7rQqd45W3fJ95sbpHH0qWIzyW6d5e2TBQB?=
 =?us-ascii?Q?pZs6BqMsJGg1VHvy+XSeD1N/CJnEQiUdNuEq3QumttDz8fVkPvBWPjoBCmuR?=
 =?us-ascii?Q?tbHUwK6nIG7A9dIIZO+vc+AfidNAPlHYqpYM1BCQ/cBaRAYw9vjndEfMAb8E?=
 =?us-ascii?Q?BG2fWqS/fYdcA40AVUMiMNv2lx8kRKTsTzj+C0JPH17s4NYLFzsphLOYVGvB?=
 =?us-ascii?Q?a6JbJfz70ZoQMNzlaL0GIKbxII8B/MeV8GyxQggH4qNt1NbFkmIcSiLmGzv2?=
 =?us-ascii?Q?hAT/dt5NWZeQjA86aaHE4YBwwKXWvhCHJGimKDNzmk/rgyEuDV12DXWUuy1n?=
 =?us-ascii?Q?0c05mAZPupsujMuiE52GoWrOBMDH+CWSnUUJAYx39hJou0mdD273L1q2DwXl?=
 =?us-ascii?Q?fjBa9h6fn5/VNHN2EXvvqwk2uWPbZSfrRialwnnlaKSnM5OaRd4tTIRvXUOj?=
 =?us-ascii?Q?p0ypPFzteWqx8TBIUVzxeahe1K0RcG328+FnwYEnWrLicKrCkpeAOf5LysvL?=
 =?us-ascii?Q?YtcMPKV7IvAxqZQ20NgxS4IpMgLizeH9PcweV3CW1yYk2B2cmhC5y7anW65M?=
 =?us-ascii?Q?VrXzcBQhHtWv6gEtdUwKQdrx9+FH30qwEWY9bqiR6s0nlZcBQJrvmfPQxuVv?=
 =?us-ascii?Q?2C6FRbpb4EZZsEEq+0UYAhkxd6I3yVqVxCf7lTzjAkVMHz1n+hBk7MtzFupg?=
 =?us-ascii?Q?vjxsHDWWOLTFZiNdc+z/IFAm2LqClRcxaryiZsPHgmHdjIKuVN7m9s1HR6Zn?=
 =?us-ascii?Q?zh31ErHgFfl91jz/Mxj0nDRPk9h61wJD88PtCMXmvyZXlFMrah2+g35eeBCW?=
 =?us-ascii?Q?k/kD+4bcp16GqPmyDnJujfwJtw=3D=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?qFn7jCRekCEbVLzo08I95SSrOzUjwh65ybY+WZWq1vTBnH9oGGG+Y6jdvAYg?=
 =?us-ascii?Q?RoU4fMEFAf1g2jvRUtfu0WE6F7lF8P7LYHo7CWmXKkNzmrYv2awxoe30wZCz?=
 =?us-ascii?Q?XNxZlxwTl+vDhfZbzkTB3nf+PtnCliQJDrab9zjtQroz7t7NpMyIcsQn922Y?=
 =?us-ascii?Q?NPekUWWL6JAUu8vbPSqXdt4AqYAy9T8jmOFw5z/B3zB+HL/jNHsoIRbwP4nt?=
 =?us-ascii?Q?B6dNsD3J2rnFu455dVvGWdHiI/inoEFiN+w4sS8qTeS13dDHrDNmeirwPVoi?=
 =?us-ascii?Q?r5sNxMxwzqFs4e2b5zwEDAfF80xm7ryLAfMMW7fK+Cq9qa2mTZTu6+oCsYu8?=
 =?us-ascii?Q?G6ZOOjyrHbunD9lNrGKYOYQnsGsFXbhsnWgk7iSXvDEGvaF2eb5X7RErnwCa?=
 =?us-ascii?Q?eQosfYG/5DANgOoyPQmT87C5zawjiq8ZVK+mEL9olq0wsyCZ6+BNSYauBlFF?=
 =?us-ascii?Q?gvG0bipI86wuI9me4SSub7ObNR8vtAeY4H9gmqNGgbi7qmE6uPUmkMfx89Ps?=
 =?us-ascii?Q?EIVZ0cgTeUXe0iWsR6zuyJrefHVmdklFvBAHlNqonohefjRrbHaG4ldktueN?=
 =?us-ascii?Q?KsFzbmSIeGYSDJ7H8kOlB/mc0UcQTAOZ+G1RLQVvrgxkuAUoudOQFYCMSX/r?=
 =?us-ascii?Q?R2w6DPHc6cqDlqlMy1JztQk7AALpG4OaTeJlszp1VUaRMpKn86SHYdr0j6NG?=
 =?us-ascii?Q?3Y7iAT55kK94szTEl00jOh7qqogjcCxsDZBT+VCKfAp5fC+R1htLuws/ZSDP?=
 =?us-ascii?Q?VuUCtoCTyjVqiJrzuG7Gz+W9Muei7/RrjPB1ETTT9tuZpY4otK4JOakYDPMc?=
 =?us-ascii?Q?oLKYMACjq4Fag7gZB1753VggbygMJJmk3MPZUB7bdazw+vQOYuL51S7vYVUE?=
 =?us-ascii?Q?ZvXbaCjVujSng/Ux771/mDzEuJ0Q14FPfiSc4nhtk/RKiCWnbZKTJ48uYatP?=
 =?us-ascii?Q?MEOjJbB1tDjXUTt385+uLgCF/SopaxMYW/O61dCi5l634Tfd7PibgAQhGHoj?=
 =?us-ascii?Q?30BI0KQiMkegHZHDU8kJtJxtF522kb4i7PTkjKPwP8uPfzK1Y7+nhtkY6e9J?=
 =?us-ascii?Q?56bAWo3NYuv2iq6I19FNL3lx67ndpARr+xyxlMdRX7WRfRfMI1Y2FWx77Aa6?=
 =?us-ascii?Q?BcoYka0NpU54FXH/VOPAummAtwItncimvfYCuAk5Of4b97mqkP4kXR30tosU?=
 =?us-ascii?Q?wMiVRDiS+pB91ZXXaSsZUmSsTWyLr7yqO3S3Rt9Vu6INK1ctyvmMSOd2m+fF?=
 =?us-ascii?Q?gjRsIbfaNz3FrwB3+dR1VcOquesacJ8JmGwBfWshyb37wrTqr/2EpPkUG/I3?=
 =?us-ascii?Q?pCiLF1YaOvNO12xNvLNTtj2gqnjfzRd/f4d4wJcHudFkRMMDIPu+9bETywl/?=
 =?us-ascii?Q?KiPsxm8Fk3ZvN2qBOQGez/z0oV75?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f9801c1c-44f6-402d-35b0-08df62eca46c
X-MS-Exchange-CrossTenant-AuthSource: LV5PR84MB4026.NAMPRD84.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 26 Dec 2026 01:07:42.2198
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR84MB3750

The panel node describes the display in its native 1080x1920 portrait
mode with rotation = <270>, so userspace rotates the output. The
touchscreen node also sets touchscreen-swapped-x-y and
touchscreen-inverted-y, so touch coordinates arrive already rotated
while the display does not. A compositor that applies the output
transform to the touch device, the usual configuration, then rotates
touch a second time and places touches wrongly.

Other Qualcomm boards with a rotated panel report touch in panel-native
coordinates. Drop the two properties so the Portal does the same.

Tested on an AYN Odin 2 Portal with Hyprland. Before the change, touches
landed rotated against the display with the touch device set to the
output's transform. After it, they land correctly with the same
configuration.

Tool use: originally drafted with Claude Opus 5.5 and revised with Claude
Fable 5.2 (Anthropic), run in Claude Code, from a prompt asking why touch
was misplaced on the first mainline boot of the Portal, and rebased onto
v7.4 with DTB compilation checks using Gemini 4 Neon (Antigravity CLI).
The tools compared the device tree with the touchscreen helper and the
compositor transform, wrote the change and this changelog, and ran the
DTB build and checkpatch checks.

Fixes: 0398b1a6d1fa ("arm64: dts: qcom: Add AYN Odin 2 Portal")
Cc: stable@vger.kernel.org
Cc: Teguh Sobirin <teguh@sobir.in>
Cc: Aaron Kling <webgeek1234@gmail.com>
Signed-off-by: Perry Dale <techluddite@outlook.com>
---
 arch/arm64/boot/dts/qcom/qcs8550-ayntec-odin2portal.dts | 2 --
 1 file changed, 2 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/qcs8550-ayntec-odin2portal.dts b/arch/arm64/boot/dts/qcom/qcs8550-ayntec-odin2portal.dts
index 2c6e63f47cce..e628043f4e43 100644
--- a/arch/arm64/boot/dts/qcom/qcs8550-ayntec-odin2portal.dts
+++ b/arch/arm64/boot/dts/qcom/qcs8550-ayntec-odin2portal.dts
@@ -77,8 +77,6 @@ touchscreen@38 {
 
 		touchscreen-size-x = <1080>;
 		touchscreen-size-y = <1920>;
-		touchscreen-swapped-x-y;
-		touchscreen-inverted-y;
 	};
 };
 
-- 
2.56.1

