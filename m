Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582252;
	b=zQfU3/5nZ4POHAPMIPuvM85O0WQzxJ1CKeGGxG73qVRQcxPm4bXQLEUFq0MxKG3KXuES
	 DPoS1GFAGvcX7T0h8+e0aQnSjzVU/GI7bvmg378Qru76umM73/VXAXzRatrYNk8hfJNMR
	 Uiza51VTm6HqJZ7+q6TwOHf2YNUET+sYWzF2QHfXzQHHhunzvWCcS+mix0uHz/+kImifq
	 0gMpNGBRU7F3FgzUfAiq8bdOuDmwJQf8GldFa+LEqg9TockZUDPTu95DJl8hUPqD05dpV
	 2ZyE9BZUe6QYRgx6+3wWQjs7OJz2WuVnOzPd3FdJRIe4AOUPV5YUGZuN9UjcYZgANQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582252;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=uY4T1Wh0D7szJWczy7O69/XO8ch4vs7D7Gjx0qOEsVg=;
	b=n4u+B8tf5PRVR5YK9AY/OsxeTUPd94pUK8TEapNze+eHDpTJy256yCX+Gtl3He5DAUcd
	 pPT2xszjf/Uk7qXwr4VV0pqDOwNg5Tq8Wbvrq/jnFB09cOJjBdOrDh+7DRwmbLtHx+23X
	 2anPbKIgLVNfmjRHr4KzZzvMow4rIzOLyG2F4WEtyJLMOpja8NwlEPkNZzyDTz1rupLsN
	 hsKBRTKw93Ly94HeW/TS9GF6p8WRH+XUzXayQRYkeQvacMw1P13hCsWxxPm81IyFU0Gw8
	 fqo3YgVl7U+FG6CaIfEFZ+9FPAPBbNj2Aku7YZHttWo1PLHNKOl1sv0Lf2P7d5HOKbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R6Dry3UV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NUJae6zj;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E36B606A33D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:24:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E36B606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R6Dry3UV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NUJae6zj
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QC1M4065270
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:24:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=uY4T1Wh0D7szJWczy7O69/XO8ch4vs7D7Gj
	x0qOEsVg=; b=R6Dry3UVGz77Ny/LY3qoydW/MoVJ+y1KqsE9W0ISBh1m95JeXeD
	ZsVT9mGGyeE27rpnLoUWeSlehXp8qpmfr3/TJbavM9WRpMmLu85kymc2KLCBSOfX
	SJtJZyKmAt0/LVVoqs2c1zezscc6auQec1CMECPHuaxb5vhl7BAKkQQDUE48gZc7
	qDeRuW6CGYrEEj9qEyFQTrhAexrexzAMaV57oJZevN27TpZT3/lK2o+Q3mw4IZGj
	Ov6fcHQSAvHhw4g6E8VvfPgyveCw22jox/v3VMhoIOvx3CBF9EGlOTC8W8MpMGrM
	KcbCnX57NXe/8dc+OZJRfGdyhDpYXitU8+Q==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmwjp8yfg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:24:10 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-95041ca2e02so139975185a.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 00:24:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797582249; x=1798187049; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uY4T1Wh0D7szJWczy7O69/XO8ch4vs7D7Gjx0qOEsVg=;
        b=NUJae6zj+pPlTD5z6KI1z4JtAuWU5ZA+rZMlxLrAon9BWRXM9SXqIy4uacQqyc0iM/
         B/AavqtNE6MnkK86ajBQlwUBPTYQ+nuMTMV7x9LZImxv8UHiF/as+TpGASvwuLLbTEWH
         B98uGZ9XKJ/slpCVV8gqMyNhM5KzFhsGvGq+knidB6HdpVcp6ErTeBf3xDlYkY1plpKc
         6JccLFJ0Ce8PvcSP0PNZMNgG+5C1fm5UexHo8w72OKylfezsYnrXJsNuGXvMLLLdGx85
         H6cj17QadNvCJdeApJuRRHMAnelcG8qwBMFiTZDwCYlc9f0nc8aa78SMNRFaQf8I64iQ
         t3bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797582249; x=1798187049;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uY4T1Wh0D7szJWczy7O69/XO8ch4vs7D7Gjx0qOEsVg=;
        b=TT6TEkJJh5oLHseoYxZhMTmbv8pkmcsh5XIwijuerHLwHxarjvQj1rbtWZI89b59ki
         ggH1zJeDPakHwFVQC1viTTuxLDwWlMLWQ9AY2t3acGzmuE9BnGAUCSpKFYqFfFNh/DyH
         EeV+iK4C4SPP72vUYFLNXuaG4nuLgXisVnwhA9d7w+sEOoPpALuXDkhFQ5K0VBAAXnf5
         jLIPF9WEBgf9o+q5JazFHCgrcglvuTiR8gow30jkezPF1h3qiG7q4DMEXCMo5Y+R0va0
         dJnM4XkZjLbKTVDDdOpP3lIOlgJ0YMKJa3mUd62mxq9j+R4t1NKdsPZ4EaevjaZmOIK1
         KDQA==
X-Forwarded-Encrypted: i=1; AL+hErF19fQJDETdczVPIm4rPu9v0NG0QX2w5fnTHyAMZG/OkxvaDTcr6PyGq1eLSNJWlzS2ySkSLmSaZiYQ5O4=@vger.kernel.org
X-Gm-Message-State: AB4q+uH2id0t5cXEk/T+Is8ELa/WKj4KWqxwFNPbCue9s0PYkMetkL0k
	WE6OfKqK6mGKxsQjohNq7K6WPXafmef4Dzvv6C9vkn1b5yIwEEZuiT01tMYZC6I1CEwurulgY47
	3SYZm7I6MeBsLI5Dw+pZdrKgPhaLP6kzqRpxrXqOa+E7SeP1QTdoiaeLztBNwJm9X9kU=
X-Gm-Gg: AZFdTZf119R09C8r2xJJZSaHW6ZPZii/IF3x36/HebP3zQs+3wibkjWGUnKjCt0O9UK
	oEvsBBS79vYaJIvIy3pi3K/QaOwN0xrE/y0JwDeIkTjVmGGPqJwAsiDmOLrb6IudCqTUr3rOsNU
	TQ5NV+sED0pHODGusbMpT2/S9aKORP3NhBZNvyfoBIcf4S8d1230Lj8YPFVFBh9SF18ZXDLzZ7i
	DjVVBZB1lM5X+k/rG1IZJtzPz67l31VSapyvoUBiNUQS/DhuyATqz/pZGxY4fMu8k04bgmaVDub
	TvQyyB7fSCGp+m3sWMGUC3hvk3KPu/oJ6geH+gGSroMfl6XppNyptODP53okWpyJdYo5hukLv8C
	QwLs7SHZmrAIgmVFktUT9FhN6H7d2L8OxKAUyqQka7Pz4pdbkhL3hwEwbRdpVLa/s7sGlgrRo6M
	Q3MCAu4RjsO1s=
X-Received: by 2002:a05:620a:a903:b0:94f:2cf:74f1 with SMTP id af79cd13be357-94f11d04f2dmr707754885a.25.1797582249411;
        Fri, 18 Dec 2026 00:24:09 -0800 (PST)
X-Received: by 2002:a05:620a:a903:b0:94f:2cf:74f1 with SMTP id af79cd13be357-94f11d04f2dmr707752985a.25.1797582248890;
        Fri, 18 Dec 2026 00:24:08 -0800 (PST)
Received: from brgl-qcom.home ([2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848ad47sm19779293f8f.4.2026.12.18.00.24.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:24:07 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, brgl@kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [GIT PULL] power sequencing updates for v7.5-rc1
Date: Fri, 18 Dec 2026 09:24:03 +0100
Message-ID: <20261218082403.51208-1-bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfX5aB9UY4N2aFM
 jKxcabyVwMPi1sXZbdRK2apZzeBU6bqmR/pwTFCpfI9U36s1NzPydsII0mVPtGoHbM3VlB9qA81
 cGY3lvTKSAnZ0SAM/XKkPurdTHTDPHE=
X-Proofpoint-GUID: WSPugTdEbjtAgDM_f1HPz2dgv6dNYaKC
X-Proofpoint-ORIG-GUID: WSPugTdEbjtAgDM_f1HPz2dgv6dNYaKC
X-Authority-Analysis: v=2.4 cv=XuJvqlF9 c=1 sm=1 tr=0 ts=6b24edaa cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8 a=Cb2_Q8YfTQsDjjc_npEA:9
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfXyDe6aiU65M/l
 4KzeDmVGq5Ebf51dY9YNlA65ZrTTbUWeDF60cA+GADZaw2okpYRDA9d29yZMQEThYZUYEacLiwR
 tFvwDANeGSlflgUpLw7/8u4LgKyKo+WP/YOtWQSqPIVTh1K8elWhtogR9fHLbRoT6nGPUqCzj72
 L5pcewsM8F8V4Bn/ljDuf79DUSc6HCHOSFVUXSvxjK6HVGc+36EmQCsXmsPUAQS+ICEf27Ue56r
 sCvptgrcNf/EO90pMBS8CMwZq33z1qlQW5AA8GXdua9R941b6915+px0NsYo+bSShRQd4svRp9y
 kJrK6rVcn4ZH7JOJkDow6nkxnuSYx7syjFdnPsiC6SpriT3ub05XOR138knvCiNs+T0d5vK05/O
 fACJKstVrHLNRRUhAnuTvOYijZ2r8AWuz/F6B8MutyGGPaWMRuiXEcQ5oSJgQt1tCF8kt41ySac
 Fv3CJxMrbzfmhE7yX4A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 suspectscore=0 spamscore=0 impostorscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180033

Linus,

Here's an early pull-request for v7.5 before my christmas break. This
cycle has been very quiet and the changeset is tiny. Details are in the
signed tag.

Thanks,
Bartosz

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/brgl/linux.git pwrseq-updates-for-v7.5-rc1

for you to fetch changes up to 11324f21602dea33522c34f8f69bbe2fffe3df6a:

  Merge tag 'ib-pwrseq-allow-null-desc-for-v7.5' of git://git.kernel.org/pub/scm/linux/kernel/git/brgl/linux into pwrseq/for-next (2026-12-07 16:32:02 +0100)

----------------------------------------------------------------
power sequencing updates for v7.5-rc1

- add .kunitconfig to enable using the kunit.py helper to test the
  pwrseq subsystem in user-mode linux
- relax pwrseq_enable/disable() stubs by allowing NULL descriptors as
  arguments
- add support for the A/D converter to pwrseq-renesas-pwrrdy

----------------------------------------------------------------
Bartosz Golaszewski (3):
      power: sequencing: add .kunitconfig
      Merge tag 'v7.4-rc1' of git://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux into pwrseq/for-next
      Merge tag 'ib-pwrseq-allow-null-desc-for-v7.5' of git://git.kernel.org/pub/scm/linux/kernel/git/brgl/linux into pwrseq/for-next

Chen-Yu Tsai (1):
      power: sequencing: Allow desc=NULL in enable/disable stub functions

Lad Prabhakar (2):
      power: sequencing: renesas-pwrrdy: Support SoC-specific probe configuration
      power: sequencing: renesas-pwrrdy: Add RZ/V2H(P) and RZ/V2N A/D converter support

 drivers/power/sequencing/.kunitconfig            |  3 +
 drivers/power/sequencing/pwrseq-renesas-pwrrdy.c | 91 +++++++++++++++++++++++-
 include/linux/pwrseq/consumer.h                  |  6 ++
 3 files changed, 97 insertions(+), 3 deletions(-)
 create mode 100644 drivers/power/sequencing/.kunitconfig
