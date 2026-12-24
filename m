Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798103021;
	b=N90bldFAVUVVqerSTn+SnoF2sAus2FWzWTJA8LhZwt3G52pl5+utkjjDHDp9PPEwu1C7
	 PCIVIOweEIPAbbgs1o0adrl47rRLrNo2II73erua4I7SMMtULZTowcBMNmOqAmd8tBMjb
	 DBa74bNvSQBfkKDuYVHFyArBQOTmCqJENMZu2C3Y97A1V6vj3J1q5sm4FOBE6tLpTlVqe
	 sybUe7MJ574LKVpVdJoslLEtZlfLA/rr12lb2sf5T8DGvNsTRp/UfITCWe0dAvVWa9lxs
	 mGDYyzVqa8OH9eloSMRSAqJRSfTr5C1bABHBb1pMqtGWpYPMHAuRZcvIwFJmbuqaYaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798103021;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=CGgK7wmO+/iu5XGwO3/F03DJu/i0hKDSbVecV33Qxk8=;
	b=wwdnR+PxhqqHMjh9r9jkjqFue90kjnUbFcTXD1HNBLKKupg9hAEdDkFuBZbiZMLl/s2z
	 mi5m91NNytoFjYx/TIW1gDA1wc0QYbPPrOVq/ifdXFGxPakX0x0D9LrmkfkswOGAYBCd8
	 j0eqNe29nhcLQ+8PPm5tAHHla8nTLtFseM5btrch7ElrxLIH6gDx8azQwaYF6lr3FY9VT
	 w16lvl7qm8BzI3O4UY6noEGq3T7kVxvRkYqxgg5J0YVikC3ccHndyR2btTybl8xeI00sB
	 +8mI+SdKH+TvND4J984O74KdWnaYBwCd94dFli2sGDjp/h82R7kHgzqp9gqj7Zk9SKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=p2hlF30v;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RsNX18Uz;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21384606A33A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 09:03:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21384606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=p2hlF30v;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RsNX18Uz
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5SBc01695729
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 09:03:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=CGgK7wmO+/iu5XGwO3/F03
	DJu/i0hKDSbVecV33Qxk8=; b=p2hlF30vJh3UNrjnodO0cWql6wlh33SVyCwrOB
	MH7dgtgKiF7d9FdpFnb+Uq1Eyyf80PEYessYRO5d0f+mAVnCbDlinJeBlzS9AN3y
	iHlfyT+5YSZuZ/1gOynOhCxbK6XrDZkiYCT5jiHYoxWgPxZRl08TIgDx8gYSF3DF
	2UxDteUfE7sKHbAPIYR1viiWQXgm3q2fxQzdccoVSZCQe8C0MV+NqrpZkYBiBUbP
	bltgbQrWhJy7tsd/g42LugyZUCk84YME0TnDt6cbCCz+GYyv7qFn+pigss7wZJHC
	r7hy0gjh3D8211ZSFrl7S0VrjErHJAjiljEjyjeVk84yWn9g==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrb3yv2a0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 09:03:40 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1cd844d86daso1253728c88.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 01:03:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798103010; x=1798707810; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=CGgK7wmO+/iu5XGwO3/F03DJu/i0hKDSbVecV33Qxk8=;
        b=RsNX18UzGm14M1P9zG8EaEw77hV8GV48G68mX2K0bXcSL0Nigrgf4Blp8gKz4LFAOH
         lMVvX+/JIzD+rYtFTCIfQo0LcZaPQRE62NW/69a9zYJ4Wzcc35ZIaW72XmAgItH1ne9k
         MV+Lpd/LvS0eXnKx1gnxnKt6vZl8xGaOIhWMcLYikUvuztJ+IGnT/NtvHpCOxloJYO3x
         pcI5I/a5BBievzcEdc0my3A0c9LuY015WZQZXoNDyUX7Tce9Zt08RUeBN+ICvRgN8G4L
         DukqbmkETYyFEhsX239RF1jLV/3WKscu886qH5lRO54kLrAo04PetzCqnoF+gJi5lNoz
         gv4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798103010; x=1798707810;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CGgK7wmO+/iu5XGwO3/F03DJu/i0hKDSbVecV33Qxk8=;
        b=hxAWun8Q3B31LNbq8q8kTEC6fk48Pm+kzmvKRbbVQRmKBw7/kjawfiWnIoDZfVoHwP
         WkTKLCuyVmcx/nsKeiMmPGpY2smbQqz1plgEYw0ylT4NbXX4TLaeaa21a9azEWvm4lf3
         yNakBJ0i1N2oqoxp2FLgOYsEagt8ABLQiIU1lIAme8IfqMskVG8ixlBip4Wf44M+HdxZ
         Yel3CCxPXF9rAg+1uVN7lMxkl+I06OR9mZ4EGLowA2f3dptwpKzOG8bS6BIRauwb++di
         Yv4NPJVdXtkylqSVYxhw2suwY/KzDpedAwG5QlIdcSOG0KNttiz3sUS2u6hWQarCMHbM
         y9zg==
X-Forwarded-Encrypted: i=1; AL+hErGaztKyFrWedBX3DfrE1a0x+s7hy0+M/T3BPo4fCe1d9tS4iKKcAUVG6bChSeHSxGBO7ZGF2HVkKxc2AXc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGyrJREDWyACju2q5SBfhm6O3U6uuDXU3iUGkZ1rxPHfy/430fd
	kLOb8TZb0YymudVXI1iM5V2mygeXdJfQUdxfM70IZ2EDxZ7wdUerTMVHRokRVX7IuR5bGbklzQ1
	7WeTxjqatbrjnQ0bvJUWMGlrnY8Md77zAJnVOu4IaJ+dIdUuOQL8Lv2zDkHkadY65Fyw=
X-Gm-Gg: AZFdTZfdUfm3BfNPqIU6uGgjIqOIZ6lTN8QaKmeTH0y3riEDX8OHHkKkc8Wgr9GmyLF
	iIbiVnUA3ki0zg/c7otA3B3/ZUM60Hd/zM/ACXld+6FqVxnN+uHdUieFLgD8RbsmiVkOBGEz9qz
	KThNafbWoeVKAQgjIh87dROvpYGmIPBEiaR7D8wqf9/qx9W3ZlIzyKhbBPMbsU3jw30Xhk5/929
	CtRwZ9+hqQ+TrKQroPVjBpO+wuGGJz0ojbKu+5N7K2KCPMJr+vIoAVC1KTG8IPWzEJxxE67mFDQ
	/Pg0IyDrHEm4NoGuS0j0oYEF5LqU44MjeLWfXeMky06RfGZX+dfe7AIBCV4WgG2ZoMlUM51tWc0
	zJXQWxx9D3ggFaUeHiIiKe9ASJTsLfRaFINZeXtpxNKvDYeGZJMDwCPBmcpLsjFp044eIZNJwuO
	xqYm4t8BP45qf3WP0gK3pfMkuN3ZsNkd+FAvFiF4JyooQHU7tO6kUELR1bxWYCMVN2nKANdGSiu
	Bk=
X-Received: by 2002:a05:701a:8162:20b0:1b7:743c:39bc with SMTP id a92af1059eb24-1c9b8f0cd0bmr7267165c88.14.1798103010193;
        Thu, 24 Dec 2026 01:03:30 -0800 (PST)
X-Received: by 2002:a05:701a:8162:20b0:1b7:743c:39bc with SMTP id a92af1059eb24-1c9b8f0cd0bmr7267112c88.14.1798103009554;
        Thu, 24 Dec 2026 01:03:29 -0800 (PST)
Received: from hu-anancv-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm46607037c88.9.2026.12.24.01.03.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 01:03:28 -0800 (PST)
From: Ananthu C V <ananthu.cv@oss.qualcomm.com>
Subject: [PATCH v6 0/3] sched/cpufreq: fix schedutil's boost frequency
 handling
Date: Thu, 24 Dec 2026 14:33:05 +0530
Message-Id: <20261224-schedutil-boost-frequency-handling-v6-0-25e79e59ffb1@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAMnfLGsC/43QwYrDIBQF0F8prseiL2q0q/mPYRZGn41DGqcxC
 S0l/17TwtDFFLIRLlzOfXgjGYeImRx2NzLgHHNMfQnqY0dca/sj0uhLJsBAMc0Eza5FP42xo01
 KeaRhwPOEvbvSUvdd7I9Uo2oCVLq2wpIC/Q4Y4uUx8vX9zHlqftCNq7w22pjHNFwfV8yw9p6Dh
 uktgzNQRkFWHGzNK2XMZ8p5f55s59LptC8PWXfn6kUGs0muiqy0R66MMNrVb2TxJ3PgcpMsiqy
 59EI1iIKFN7J8lbf9hiyyqUEENAZc7f+Rl2W5AwIQRJT7AQAA
To: "Rafael J. Wysocki" <rafael@kernel.org>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Vincent Guittot <vincent.guittot@linaro.org>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        Pierre Gondois <pierre.gondois@arm.com>,
        Jie Zhan <zhanjie9@hisilicon.com>,
        Sudeep Holla <sudeep.holla@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
        Lifeng Zheng <zhenglifeng1@huawei.com>
Cc: "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
        Oleg Keri <okerixx@gmail.com>,
        Felipe Infante de Castro <felipe.infante.de.castro@gmail.com>,
        Christian Loehle <christian.loehle@arm.com>,
        Ananthu C V <ananthu.cv@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798103002; l=5753;
 i=ananthu.cv@oss.qualcomm.com; s=20260903; h=from:subject:message-id;
 bh=prcTFEMOvuZz1OAXBVo5eTaG0ZYyJg36+v+xkt5dCcY=;
 b=x8WR/TxH/hNN3jLR7x6FQ9O5lG1ybzDqCVfmvc5WHbqSafaSJkapdyi0db9OSB2ZwFjmFCFnI
 7WVMYNacX1EAGVPsPe/BitoBfVZ746I0e4YHibGAKR/Y7AsGxjZ6A0h
X-Developer-Key: i=ananthu.cv@oss.qualcomm.com; a=ed25519;
 pk=gutNfLSMVTRkB+MxVviMFq9I07C5qPe9xHY2J5XCMpo=
X-Proofpoint-GUID: IbiG1zh46eealULULUpF9yedm5DB8gTE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAzNSBTYWx0ZWRfX2lFmZp/FqAuo
 IWaKejKUhE5Mp/vRVsnvmurfVrODSV8CWfrempXIbBGiichEBJfj++eB5VSYwmZI6MsJAkxUv0s
 IHB0lPBVEAjB01ToWeC7pNgvLQRx5Qw6N84Tnv08w8mWByaBetjDw1NckVaj8fDaLjARoiw5WCm
 VFCDqFeAbBh17oJKAT6Ly/Tia3RTOUOnAF5Wrx/DuayaMxFxpT+mpXe51QGNbQZWFUF9y15+kTi
 c0cZTNlyjFF/1d8MLMRwrMNDE6Incw8Za6vEB0AWJSXc9RuLj02gLOn1v9LsNmmF3Xv4PKRcqAp
 ZfiVGenTjuVWQ8jscXmpQWJU9vMZx7AUm+5LmL9AgACtjdtXKYdyvOGTmK9+hgYoVVsh+5T2VP+
 u+4LhGn5Wbi1Bmi60YQ/ATBCi/U/untapSLB167kmRG+dtm3nEX+Shwog1bAOAcgODYeEV30MD2
 DjhEFP6JQHD3sEWwUhg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAzNSBTYWx0ZWRfXyt84DYoUogRi
 6WfULhd9dJEhVB3ZtflEvRLWpZKkcsiDXhM0Nj4hZktzlZJp6Fo3dnM2n+Hbu+G9cIwCq3DWu7C
 oH2aSC/xSe4e75BmD3dc+rmyJSEEDUk=
X-Proofpoint-ORIG-GUID: IbiG1zh46eealULULUpF9yedm5DB8gTE
X-Authority-Analysis: v=2.4 cv=c78+0h9l c=1 sm=1 tr=0 ts=6b2cdfec cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=QhoCeQnZDXGtS9NigNMA:9 a=QEXdDO2ut3YA:10
 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 adultscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240035

Schedutil's ability to reach boost frequencies depends on the policy
maximum, which caps the target frequency, and the per-CPU capacity
frequency reference, which anchors the utilization-to-frequency mapping.
CPU capacity normalization must also be reflected in cpufreq pressure.

This series addresses three related issues:

1. Disabling boost can leave the policy maximum at the boost ceiling.
   Allow the maximum to return to the non-boost limit when boost is
   disabled. This issue affects cpufreq generally, not just schedutil.

2. When boost is disabled at policy creation, the capacity frequency
   reference can reflect only the non-boost maximum. Base the reference
   on the highest available frequency regardless of boost state so that
   schedutil can reach boost frequencies when boost is enabled later.

3. On DT systems, policies initialized before final CPU capacity
   normalization can retain pressure calculated with the old capacities.
   Refresh cpufreq pressure after normalization to reflect the final
   CPU capacities.

Oleg Keri tested v2 and v3 on Lenovo Yoga Slim 7x Gen 11.
Felipe Infante de Castro tested v3 on Surface Laptop 7 15" (X1E-80-100).
Thanks to both for the Tested-by, these have not been picked up because
of the implementation changes.

Logs for the frequency fixes:

Before fix
----------
\# cd /sys/devices/system/cpu/cpufreq/
\# ls
boost  policy0  policy12  policy6
\# cat boost
0
\# cat policy6/scaling_max_freq
4454400
\# echo 1 > boost
\# cat policy6/scaling_max_freq
4723200
\# echo 0 > boost
\# cat policy6/scaling_max_freq
4723200
\# cat policy6/cpuinfo_max_freq
4723200

\# echo 1 > boost
\# cat policy6/stats/time_in_state
355200 36958
4454400 650
4588800 0
4723200 0

After fix
---------
\# cd /sys/devices/system/cpu/cpufreq/
\# ls
boost  policy0  policy12  policy6
\# cat boost
0
\# cat policy6/scaling_max_freq
4454400
\# echo 1 > boost
\# cat policy6/scaling_max_freq
4723200
\# echo 0 > policy6/boost
\# cat policy6/scaling_max_freq
4454400
\# cat policy6/cpuinfo_max_freq
4454400

\# cat policy6/boost
0
\# cat policy6/stats/time_in_state
355200 40147
4454400 79
4588800 0
4723200 0
\# echo 1 > policy6/boost
\# cat policy6/stats/time_in_state
355200 44834
4454400 93
4588800 25
4723200 569

Signed-off-by: Ananthu C V <ananthu.cv@oss.qualcomm.com>

Changes in v6:
  - updated fixes tag and commit message for patch 1/3 (thanks Zhongqiu and Christian)
  - picked up Viresh's Acked-By for patch 1/3
  - Link to v5: https://lore.kernel.org/r/20261218-schedutil-boost-frequency-handling-v5-0-9724fe992c7d@oss.qualcomm.com

Changes in v5:
  - drop the frequency limit tracking entirely and instead add a 'forced' arg to
    cpufreq_frequency_table_cpuinfo to fix the issue of boost disable not bringing
    down the freq
  - patch 2/3 now uses a function to find the table max again, but with simpler
    implementation (thanks Zhongqiu).
  - Link to v4: https://lore.kernel.org/r/20261215-schedutil-boost-frequency-handling-v4-0-815d46bee40f@oss.qualcomm.com

Changes in v4:
  - patch ordering is now changed - fix for freq not returning to non-boost is now
    patch 1 and self sustaining, and fix for boost freq not actually being used is
    patch 2, dependent on patch 1. There is a new patch 3 fixing pressure reflecting
    stale values. The broader idea is back to using v2 logic.
  - Track max_base_freq and max_boost_freq in cpufreq_frequency_table_init_limits()
    after each successful table validation, including reinitialization of an existing
    policy, and before QoS initialization for new policies.
  - Use new limits in policy_set_boost() and seed capacity_freq_ref
  - Add cpufreq_refresh_pressure_all() to refresh pressure for all active policies
    after final CPU capacity normalization on DT systems.
  - Link to v3: https://lore.kernel.org/r/20260929-schedutil-boost-frequency-handling-v3-0-68de169498c7@oss.qualcomm.com

Changes in v3:
  - dropped max_table_freq field and added cpuinfo_frequency_table_max function to retrieve max
    available freq instead
  - changed the condition in policy_set_boost for not relying in cpuinfo max_freq to be whether
    boost frequencies are available, instead of whether a freq table is present.
  - changed fixes tag for second patch to Fixes: db80ad776cd2 ("cpufreq: Remove driver default
    policy->min/max init") - thanks to Zhongqiu Han for the checks and suggestions
  - Link to v2: https://lore.kernel.org/r/20260908-schedutil-boost-frequency-handling-v2-0-25312a713699@oss.qualcomm.com

Changes in v2:
  - introduced max_table_freq/max_base_freq fields in cpufreq policy struct to use for seeding
    capacity freq ref and handle frequency switching during boost cycling.
  - does not try to update get_next_freq or drop the one way guard in cpufreq_frequency_table_cpuinfo
    anymore
  - Link to v1: https://lore.kernel.org/all/20260806044230.909961-1-sibi.sankar@oss.qualcomm.com/

---
Ananthu C V (3):
      cpufreq: fix policy max not returning to non-boost freq on boost disable
      arch_topology: seed capacity_freq_ref with highest available frequency
      cpufreq: Refresh pressure after CPU capacity normalization

 drivers/base/arch_topology.c | 10 +++++++++-
 drivers/cpufreq/cpufreq.c    | 26 +++++++++++++++++++++++++-
 drivers/cpufreq/freq_table.c |  6 +++---
 include/linux/cpufreq.h      | 17 ++++++++++++++++-
 4 files changed, 53 insertions(+), 6 deletions(-)
---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20260804-schedutil-boost-frequency-handling-8e6bf2387a4a

Best regards,
-- 
Ananthu C V <ananthu.cv@oss.qualcomm.com>

