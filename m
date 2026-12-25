Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798157511;
	b=nEGMMGcnidTPT5z7LbpCl8qIh0roloOB8QRVIK/tBa0pnycIFt0UThjgSCtTdGAx7BOU
	 iuOWiAD6jwxfa+kxNkVgD34edwVHhAIjegWYXhkTnRPkxPGpXZ1Fomha0w/r0ZAp1++vn
	 Zx9NgriP53uL/N03OFe8AnRtkj2FyJBRZQ/hqEx2o8+uxQrQjucwd/Mc/3I5eKSrAYXUn
	 +EQpVP8celhShPBJfXVu66tMqbaA/yxubRvNy5+rx/NY9ltJYMZB/nqAkhTbYbA8R0mmB
	 4AkQ4sPga4CJAL877n9RosHAgFQRBxS9kwL1CNDxReoQs28auKwJWrKABshvVqwqJIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798157511;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bAycb0GOMAFKTG4Zo6z42sFSpWREqYgKFEVmqKbP2f4=;
	b=hxVUQrlYLjnV5WbQJOyfARUq28F1v6KRulGljh585I6/8lioTdmL4NJ7OKByAG46mzVn
	 2pVmN1ghGJdbLrQEJxuuWIpeDdMs3jQX6prkskwkEYqxsuDUyo2HyLzncX2cl1AoPQZVK
	 1G0YdjLdgV6kNV8AwYnJ4KdcpWlU5UnYfOnB+jF7QFlWvsld8MTTWM06jGP9D7yoZRtcO
	 BGMtHmVUzvt9nfNAzZu4eYY60eh+3SVks6OpuLfAfJTo8bsh87rqSEh4K/f93rnAA4Elm
	 epJoWOZ0iFzCXlJcLd+GMivgAFKD99FyOgRPvb3StG/KsfiVgQWsc+Q3lIGwfSeCyoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d6GVrS85;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Dy73Vjbw;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0F4F606A320
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 00:11:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0F4F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d6GVrS85;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Dy73Vjbw
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BOKlEBL1534584
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 00:11:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=bAycb0GOMAFKTG4Zo6z42s
	FSpWREqYgKFEVmqKbP2f4=; b=d6GVrS85XNDZAmTZFSZJeSnOCbMn490qnZqK3E
	bTBz0oSil7Rp/hFRf14AgyGWYghGELJjzTSEeC2zSUYAszAAZ/zmWb0s7TgBR8bd
	qKYIC2yYPnTO075L6oN2OlQYDNPcDc5rcGy5aeEkVLP8b3Iubgls9C0/12O27O6K
	ygdMDUckdiZCy3fkdl3hmGT0jcn0xIMLpggqgviaIxan5AX+XOik42rEjwgaLySs
	RDmsoIpu9AjXKSGqn5zH1maxi0v8wpdeN7aXYpQw0VO4tr0Rm7k7J1+cqKVrKZCD
	W7/RYBW+Ajyn8zPQ/2hiwRno5ZD+ub3C/NH7fIA7F6UWjgvQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js9g00ecn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 00:11:49 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-953fd87160fso463263285a.3
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 16:11:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798157508; x=1798762308; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bAycb0GOMAFKTG4Zo6z42sFSpWREqYgKFEVmqKbP2f4=;
        b=Dy73VjbwG0ee1P0lmZcm6xboBMNKMo4dSBcRhhzVkTtQIeUUqjMBY4JDi0qJyH/4Ee
         0roJOsVTXUhp3T8sCQodUcaCN48ISVEPSi/dTrjfcar98WIzXHTxmL/DOuMAYS+LKf5c
         a5sltrzkgGSeFEOnM/A5ggHB+WDmGxNH0Hb22UitIi3bv+w0EVqzRREM/dIl4nN87oEL
         uvwiVJU3wX72B/oTAdnj/e9wPxZPjc/md12azVvdehjslWN5Dpqzvg5npn93S6B3WdOB
         eWtUCV1RYohGVFWsdCWUAymY+q9asc+AwNzb1KQ1iT2UGf9VtFMibSOMMtavn4w9H62F
         FtKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798157508; x=1798762308;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bAycb0GOMAFKTG4Zo6z42sFSpWREqYgKFEVmqKbP2f4=;
        b=G+L/iTSCeDfus2aREmteZPkXhHfyEs82P7qw9fWTFPV8+Q+T0oGXbmAyk7BQbgzr/S
         gro9zN6BZ1ZR3B/j0phZL16BEhJrG9ycjJDsg375i06+qhJD1cuQmUgTzTZuVlHPRZ9Y
         npi7bHFHzFqKBPhfAzHzdno9ANoJqdyTHyDcvrVfH3LDcWpg1K5iS9vIvEJc3qK6EmMU
         Ujf1xnOR4YzDI+G/TAQ8K3HY9oFSYlJ0+BhhSgucJNGzCHRFUwWnPMWDFo3WMC4rvApq
         9q9RY6RLQGCNV6GtOmuvfuLVaxGxue9OAPgsCTSsadMDOZGebK4Iwdz74wslzmUX9ef3
         aIpw==
X-Forwarded-Encrypted: i=1; AL+hErHx5xiNE413cMAyVsNCcKuUT0gNVdLd2s4SR1OnopogFzx0O0s0JypmpC62UN1Fq5n/Q/GZGKVz11dKhBY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHDZE245naI182Y7XrAuEl77n1RWoSRjLFWli5bkAaGV7URMcg/
	WDHLVyPv7XTlz9LdvrYjfaLewSCqKc1N8eyXM6uaZvYIScCjgcki3fKVe/bFMukCauUAxPZ6sp0
	LkKFVJyI/D7O3/cB6XGFgWDEddl1JtQWa4cMqRcpDiwuS/o+oMUXPh4V+7RKrRiTng0lzYs6Ykj
	g=
X-Gm-Gg: AZFdTZfvMP/2j6b3znuFdRgEpBIk12oDwa/5MZCfS6Zc9GoSAfHeHYiedPy8B4C0pDA
	mpzw2RuTAqSqFNqjDED7uzrkM/OfRYGevw5bVMthxnDgOv+Qbo3Fl+KG9qXNdMnhLPh/BHu8T3l
	gKBzY8K7ui5O7kgo5G+3d6earWzKWxMNlGNiP6d5eFbuloXHX5Lfkp8QYQ8Cq7cBeGtLMmMqJR/
	at7B674yq3DAk8XmADnrmqAw58LUKtq1HEGi/1QmVL8++CYIotwvDZBIL191Zk26PfAZiItEzLn
	L2zhrt0TIbLA4D1XsmbAIaxs9TsEFZpQroVXG4ocr9eXOVZleQfMM8jKI1zrtW3lSfVxtHvSVEw
	OFtkLSdhoZFbyUoMkzZ2+WFXDHVL2yNK58rbUS6jrVeXoba4Ql0iIC0p6KnPYi9L7yWGNA+kygf
	N15+Fx2tQE16tWwLz1hrCJD1VNsXtrUtE27oTeIn3jmA+3/2KszaPWPU3Gc86vt3lcc1YRTX5W
X-Received: by 2002:a05:620a:44c7:b0:94c:980b:c2f3 with SMTP id af79cd13be357-9562926435fmr1980554185a.7.1798157508091;
        Thu, 24 Dec 2026 16:11:48 -0800 (PST)
X-Received: by 2002:a05:620a:44c7:b0:94c:980b:c2f3 with SMTP id af79cd13be357-9562926435fmr1980550785a.7.1798157507682;
        Thu, 24 Dec 2026 16:11:47 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3bfc3b6cfaasm31691671fa.3.2026.12.24.16.11.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 16:11:46 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH 0/2] regulator: qcom_spmi: speed up voltage changes through
 the SAW
Date: Fri, 25 Dec 2026 02:11:39 +0200
Message-Id: <20261225-spmi-saw-speedup-v1-0-8941a399a12c@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIALu0LWsC/y2N2w6DIBBEf8XwXBIXUNRfaXyA3bWliZeCtk2M/
 156eZuTzJzZReIYOImu2EXkR0hhnjLAqRB4ddOFZaDMQpWqBgVWpmUMMrlnDsy0LZLKVjlGAFK
 tyLMl8hBeX+W5/3Ha/I1x/Xj+jcj3LX+tv5rwLrHEeRzD2hXWKI+VHwBBkUHX1MSaTDWg1sbaB
 rRWRJUR/XG8AXYXphTAAAAA
X-Change-ID: 20261217-spmi-saw-speedup-d092aec11d29
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1051;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=5bIHZlK+cIZoWOCplxh50x8y/KVOI1Re3M8yV5FZ+r0=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrLbS+GpboyVBIONugp0UHfrCcdAuaxHYc0yFEr
 k/65HId+OeJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCay20vgAKCRCLPIo+Aiko
 1ajwB/4md2YiAuEPu9laKEOruf/XA6k6eo+5H5T07bh7PW4y3zerMyKfXXw4Ixs6I3Abv8Ma8T1
 pS/909E5NvMGvbhA0YHPUhiP+WuuYL/kGjEV9vy5nbmo2MfvFmqeHbbvBnYGQ+7a4F6YSPrLaku
 RGGs55Ej8xFMbPbO6sbo1z2CKMDu4HUgP4hTjcuuXvmVfRHHu9rkAtWKWlh6w/oNpPsp6JzPPgo
 Of06+QdHPY53cmuSa+RciR3T60bF9WPKDfdciEt4bQiu7BbJcrMAnZTcEBT3xGu0a+UOzBZBQzo
 usoL3wtchwzNcvZTFOD6tkGTbCtBDON82G8l0fV7EbzUuE4B
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAwMCBTYWx0ZWRfXxJVDeSevWSmt
 8QyjrtSF3JqnLh5m9ZFLViIPCxmITvPIFpx/tSb0C1ZmeXXGwLR8WgOXk9Mz34j4KB0b2oMMHk1
 2ryf9XD0i/dpcPhEvxUrykJi82sjjt8+8ljKNtFxAuYOL8p5iY8nRyLe0gnxYzfLVnLuJPyIq34
 xqvdppLx/n7oSJuuzRzs85SjuUTs2FF4rkMftcgZsgpt/EkPPomZcQcOsvgZdOa5mfNG1TUcq8D
 qUQTKn4yYyVqNEltzHSWtnS+6VHesZuaTMp+Q6ur/A5DnTkoiD+Gtn53KqL4kXZSuGKnK2ozBTI
 ADHiiSv9qEf3jMuCIpGn/eU1jdE1+8WUPu47+NCB/i/1mWERvERQnn77uiJyedZxmPcAebyeqWX
 XF3jeQ2gbskGiRSm7OGjUPRUtbFc0HOneOfKG51011l6bMruAXmaiPAMjxJiwdwMvQQloraomU1
 VVbQYFXGkV1mn7Y5VBA==
X-Proofpoint-GUID: 3I9tWkGNNZOxIGjrfNBamNYRTTCit8-t
X-Proofpoint-ORIG-GUID: 3I9tWkGNNZOxIGjrfNBamNYRTTCit8-t
X-Authority-Analysis: v=2.4 cv=E7ZYNqdl c=1 sm=1 tr=0 ts=6b2db4c5 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=MV6x0H1XQabcLG-kFIwA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAwMCBTYWx0ZWRfX0fzGqKskfFW6
 P2UlX67EDtVh4d3mczwsZCGYGjdkD4xJcxid/i7e5v+yVpkAZMJcdliD3Z03S8fFkgKzGoL0UvG
 mJOjjO3z00/haqKK7XuL8Lz8Cw5+fP8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_06,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 bulkscore=0 adultscore=0 malwarescore=0
 spamscore=0 lowpriorityscore=0 suspectscore=0 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250000

On MSM8996 the CPU and fabric clusters share one rail, which is
programmed through the SAW. With the rail scaling together with the CPU
frequency, every voltage change is paid for by cpufreq, and most of that
time is not spent on the voltage: the driver interrupts CPU0, usually
idle, to write registers any CPU can write, and the regulator core reads
the voltage back over SPMI several times per change.

Together the two patches bring the median time of a 100 mV VDD_APCC
change on db820c from 646 us to 325 us.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Dmitry Baryshkov (2):
      regulator: qcom_spmi: program the SAW from the calling CPU
      regulator: qcom_spmi: remember the voltage of the SAW leader

 drivers/regulator/qcom_spmi-regulator.c | 51 ++++++++++++++++++++++-----------
 1 file changed, 35 insertions(+), 16 deletions(-)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261217-spmi-saw-speedup-d092aec11d29

Best regards,
--  
With best wishes
Dmitry

