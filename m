Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797597557;
	b=yUuxg0FTXYoU49fmtkM9kyf2yxDF6s4v23vwx9RGkraCFd9Wpl2MV5FI5WwJGhsPHT0i
	 x82r+h2iCJbYlgPfALh0nlrUh76zneKzcLmM0NF8s1pBJ8ZdGm8feSQzUlt58HVG5TnF1
	 P/3hSSI3DBnk34ghqRUD2JecMiBCysf4InAL4C+t+613jL5GolnZfx1teXPtbSLJtuyn/
	 c3J0KAnNCV8QQCj2YcOSsrxkLj4rWGrFs2eZJapeSm5FjAJzr+IkllZTovzg3X3tMKIa7
	 5M+cQ9+Tr+aZ8QarMF6Jp2slKup4NlxQt2xFeC3qQRCeHCCFvswC8uYoNxGheZ4sW6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797597557;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=OIqdVn0sVWrb7N6BCewT37dw1GA56nqZXDVw+gGv/b4=;
	b=JG81g44Mvana3qe9a2hSoQWaqhhBne4SPDqE7DZY98BOCSjq5Zi69Pa389/f3fsnUDHh
	 3vFU5+fAJ7LTfFhXt3rlQYq3OexILjrYB4fwf6eZ9bCm1IkL6V2bPdNPG0yxRzY8f9D6I
	 yLYqZh9L7cb7xt8a7dY4JN0pssnuNv1U4iZXsaLG5Hz3EyaG2MopGVFr0P9X1io/SUck7
	 fulZ8xWBUoO6ezIeXHI1nZVxbGk6h3/yb3MaID0zLwaQb9TQEbTgmT9GS7FbzvIcN2WKy
	 yAV8t/hdU5U8cs6t1JdnD73FXyPG0MiLXplVHfyDoYc2oG0D4u0o88NepSPpnT/rtfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I38yHPWF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OiAhbwcr;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3A23606A680
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:39:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3A23606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I38yHPWF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OiAhbwcr
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBg2mO3795602
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:39:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=OIqdVn0sVWrb7N6BCewT37
	dw1GA56nqZXDVw+gGv/b4=; b=I38yHPWFtG2thH0JsB+OVa8V/YobItvNqwJ1Zc
	IiEKa7lOWJCmrWat1LUqJub4pjohe1M2/lFkufJBtXaER/SFKn8wbDcVcEntPFou
	L1UEvMkscYjuGUQp1AZFgWUEbJEiV8ZYUqOnsEV5HGzet2vyqZvEFDEtpi778g86
	P10vUfUu3GV1vXr52ZUJArb8xDz8p6L3barFSO9q7mDk2Ybn34gCVwegVDcc8M+u
	PSCBilp6wm4t4vjdtKlaoq6jKPa0FA2qT1QoP/jltpXSGc9KuhjsJCKCndMyUHI0
	EQdp2BasABcTPztQK4GnthQG2GeRleVi0VK0rf33F25Lw1vQ==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmm3149ab-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:39:10 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f398eed127so32127535ad.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:39:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797597549; x=1798202349; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OIqdVn0sVWrb7N6BCewT37dw1GA56nqZXDVw+gGv/b4=;
        b=OiAhbwcrZdLDSFH59PI+H2o5jY1hr20EMqEOroILP9zB5dLJIX5GQgyLUt2f9KdlOl
         EmjooQr2kAS4xgxqL062Mim54YDAhmde9zhLM5HFlKpivbZqWF3HXGLOJPUXJxo4Xs9f
         Q//cmPbzAAnqKw6fBYbaxb2DcJ6WO5Z8OmT4Q16xsVOV4orZnj0be6uj1mMuDkg6wC1r
         nC2/ITQsLJmUmiHVl+1PvCFVbdeK9OgSzf7vdfTAU78PjI/+I8khIyivNP1gznjv4t7+
         UdoT/DUsHx8YrZnIw6usoxMguEMUYe9ZDnO//U4EN0XgPLLP4RKDDX2ZpecXelhyJuVN
         iIYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797597549; x=1798202349;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OIqdVn0sVWrb7N6BCewT37dw1GA56nqZXDVw+gGv/b4=;
        b=KxSckSmxk8leXWBjMhFPA4+z54miwEjacFXNeXrkHGnjbSbneBuZTruEeHrQ3nHA9R
         +l6oCPC+Auzpeg6o52qIrpReXVE9Js71bkn0Ku4AkaXXZ+w+3zquCj5UeIJbwycnGe0k
         Efr2Y9uMK53eCuoEJI6R33nzE/2lMwoQ458DXLqgXiNHMeqjbsUQQ+O6EBqXHIP4l97V
         jNbUSWBO/qod63RzNXrVHA6DlX1r+/Fxt2w+OCeTm8tRdg6pmCEBMTzW1royKRwGRXpk
         aFl6j3ukoBa8PQZdWZeKdtQRJjobXtfrSnJcky3+EFQj72AKC4MpCdm/9HWTRGlVy8gt
         R1rw==
X-Forwarded-Encrypted: i=1; AL+hErGqP4z+f/hES/lsLggnELM0ODMa9p9fVjcRN5AWqaEtGL2kdEIrI1Br/oIVYfbPrRvzjfFVDjuMY6NbvJg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEcGZ9Vpsv3qAh7UEtJgJ3tnCUQ4qpb7BvnmY3RppxID2I4MDPq
	SxnxIHaGhae6miSh0Zp1jh3evds/1HSL5TcajEEEecgNeBGabZK+YPt8qimmP8bfW7dA2ApIt2p
	IAAvfvEPnid3L2mt/Ro0QVPTOcBM1PEEA33D19fRTLqsNr761TWYUg17H5ZGi5Vy4m+I=
X-Gm-Gg: AZFdTZcmwWwfZfLQ8oLcXMXFdOn984LcNVQflRHjo5eATQCc6kxxamYKR8YEPzjCBHK
	qfp0JCZimxEc3C/BJmMLJkGyd2RzK4xckcOVWslbT+oZy0nIPB8z0Nq2IANHWDlAmvXvYilyE/j
	avWsHUJq77iOY1vXGH4il7VbI2Vj9C5ZOAC5/8ETxm4+Vb6QryIDatsM1AnxxzanEBWolSi5c6J
	+alKZQ1X5Dpfi2WPVVXmqpOfUyrLkdULYu8VsaZoJNi+OSu7NL3dxvoA1/0bZJU70S3aGVovlwO
	iCenJpmpx7o3hQHQqzPm1KH4a1l0CoLMMMU2UzdDb+SB6epgkH5v0OXzFM6SS9gTR63wyJBvXJX
	LPg8iNAJpSc4fcyKf1JkcUNfh7Heergq8o5hhd2QLEz1DkQiOhWxDvTKANXvHozttih99jeuYN6
	mNhL/qjszviDTHPkLKcNZgpMAC0BYpccT2A2HenIMdFpWXne0KPtvUM0b8+C86QuD1PN1t6xmWb
	Yc=
X-Received: by 2002:a17:902:e5ca:b0:2f0:6576:280f with SMTP id d9443c01a7336-2f548caa25amr52440325ad.19.1797597549276;
        Fri, 18 Dec 2026 04:39:09 -0800 (PST)
X-Received: by 2002:a17:902:e5ca:b0:2f0:6576:280f with SMTP id d9443c01a7336-2f548caa25amr52439985ad.19.1797597548723;
        Fri, 18 Dec 2026 04:39:08 -0800 (PST)
Received: from hu-anancv-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f53583882dsm55746325ad.2.2026.12.18.04.39.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:39:08 -0800 (PST)
From: Ananthu C V <ananthu.cv@oss.qualcomm.com>
Subject: [PATCH v5 0/3] sched/cpufreq: fix schedutil's boost frequency
 handling
Date: Fri, 18 Dec 2026 18:08:47 +0530
Message-Id: <20261218-schedutil-boost-frequency-handling-v5-0-9724fe992c7d@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAFcpJWsC/43OwYrDIBQF0F8prmvRpzHa1fzHMAujL40ljVNNw
 pSSfx/TwjCLFrJ5cOFy7ruTjClgJsfdnSScQw5xKKHa74jr7HBCGnzJBBgoppmk2XXopzH0tIk
 xj7RNeJ1wcDda6r4Pw4lqVE0LQtdWWlKg74Rt+HmMfH49c56aM7pxlddGF/IY0+3xxQxr7zlom
 N4yOANlFCrBwdZcKGM+Ys6H62R7Fy+XQzlk3Z3FPxnMJlkUWWmPXBlptKvfyPJP5sCrTbIssua
 Vl6pBlKx9IS/L8guc8l4KoQEAAA==
To: "Rafael J. Wysocki" <rafael@kernel.org>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Vincent Guittot <vincent.guittot@linaro.org>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        Pierre Gondois <pierre.gondois@arm.com>,
        Jie Zhan <zhanjie9@hisilicon.com>,
        Sudeep Holla <sudeep.holla@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>
Cc: "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
        Oleg Keri <okerixx@gmail.com>,
        Felipe Infante de Castro <felipe.infante.de.castro@gmail.com>,
        Ananthu C V <ananthu.cv@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797597543; l=5478;
 i=ananthu.cv@oss.qualcomm.com; s=20260903; h=from:subject:message-id;
 bh=eSSQ5U0fe/xH4twmphrGCGvh9xQLp/HCPvI8R+wULik=;
 b=zRihMQ0Anb4GA3zc4kLHh2YmWE0lpJTmHUW/6DSCLbN3bZOG+/zDfN/FpzeWZD+CCNBCWLsWx
 tEWyrxM4GtXDB+/3Bkhw/Rluis06/OwJM5F32NuiREJMEHQH68tpsZO
X-Developer-Key: i=ananthu.cv@oss.qualcomm.com; a=ed25519;
 pk=gutNfLSMVTRkB+MxVviMFq9I07C5qPe9xHY2J5XCMpo=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MCBTYWx0ZWRfX50bbNq945a0a
 OhsNLjnQZK8M21gWBnqEGgSvBgTZJueyxJYjrnEcYReu54pvKspM8mn5R0Pz+x97Ta7aYbo6iSR
 vovYmId2FR4gSs+HZeh5zRXAoHUohHM=
X-Proofpoint-GUID: wdc7NM1GbaF-A_7ep797l_irukqFJsLW
X-Authority-Analysis: v=2.4 cv=AqR7T+9P c=1 sm=1 tr=0 ts=6b25296e cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=QhoCeQnZDXGtS9NigNMA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MCBTYWx0ZWRfX86LZxCZiTtyx
 raM0jivViemY8avfjT3X4Qyj1FgOFJyIKdA+A2M/Yg1jbeMlKlzOq0Xy3bKPEWNCO8oFEGq6BBi
 d8P+DtpSfQ72ayjgTZOJABdbO74DyEO9ttxk2J75k6fJweD9T7dt0ONcRNIg9B6uyWMT98jyHL0
 2jzXfazR1hO4Qcif6BUxQrqV5edMoXGj7Hrk4xVVlqOs9jyNlRDsul97TIWbT28DgZfTNEC/zvU
 jtBGHInNpaNMOkGDSonkPrUD/ojrymiVPCGX4R6xwsgtive1YYFL81U82MN8k5JJT9OjJmwuh9q
 YLAEvd2EoWxDpc8SZ5FGRLU9QvtPtZc9nSfgQ4wjVFTDb+0lkRvxR6x3gczx+GdnUpVe+DU0ynD
 X6gdK5dwAPkuDwH3ChQ58+2orwEF/s+Cmshps264zQvSDtgpAIalE9IPhNOFkaHebwvM5/6jkxW
 BG6I/8+b8uiVjyClcSw==
X-Proofpoint-ORIG-GUID: wdc7NM1GbaF-A_7ep797l_irukqFJsLW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 spamscore=0 phishscore=0 lowpriorityscore=0
 clxscore=1015 impostorscore=0 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180050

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

