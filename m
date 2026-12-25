Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798192279;
	b=NFGCA7bB+Wy7ZdRVQqWQb8Z2sAmDQQmrWyWbz3y5ONWiJqP/VB5PupGSa6zf5cafq26S
	 ENQkNhUpAH9rx69YYHdxeFuxRpfrfB2WVMXBMGyavwF6/dD+N6N7TGx3H/zsphpFjzLiq
	 yS2A9YYSmGJnb27YjJyOmr0vfeGvvAW+CsPEnf+E3MgIUomQkcYeaShRHb+7araD4Q21x
	 ZVybIK2GxUeSHsURF6sdVbNdJ5LnVrIAYq8z0JTSFdbRaux9EtCy8+nMzQVruJBaae4EG
	 cpl9FNhhXWU7W6wesupfpEiuW/SEN2k1m71BCMuFlj1SPkg0jezzeu/dKCSQgXR0u2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798192279;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MHLIjNCecKG3aEf+E1XISd7NmGnOTJJfHuKwFMWNek0=;
	b=4DrvUMheQTUCcUCbGQsyfoEX8CS4IMvA2bQl5YbbqQlnVL+votJ0M6RNh2d9Xn9hJpBf
	 KG94wmXimRcssam8+sCBnINffJ74uLpMpPPUIMvE5G1s0OZue00E5UkZ+S3IlOH2NjNac
	 XLqz1yt/RZtWcpvEQ6hgunjFsGbfPfyfLrerfABjAwG5wM62GHTbVFTgP4x3FWNIFieYh
	 mmGzDFIWiShiullRBnbhfgcCkcw1jmLguqhg9tRb4BZb/0xGy30iC+63eLvdfnM0LXT5+
	 otetkegW1OuqtSGjBCbyUe9HMNH74w6wrB6+NBk6zpNBJjTtBuI6sBW81b1n7pkqMZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I6PFOuts;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fx0hyoAZ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 190E5606A320
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 09:51:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 190E5606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I6PFOuts;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fx0hyoAZ
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP86F3i1514200
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 09:51:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=MHLIjNCecKG
	3aEf+E1XISd7NmGnOTJJfHuKwFMWNek0=; b=I6PFOutsAedCnLU5NPTTnNs1EOY
	0vwd0H0geEpCbRednB4InJ4ha6MpwoCYMZnCD0CuD0iZxqosa7uSQdARihs79Zgj
	oQp7OCRP/rAZZXa20oDsQh7hWruURMsWYGwk5biktHeeqGyJvh+3Rg8QkD7CaLYh
	9z5IbF0ntRniMGJNNXJFDYSpxMYldkA1F3Jft/W5O0y1XcWZQwQ7+lPwMP3RaNso
	/+1xxtBXaEcQjy4sfrb7/lvEqJRXc4rrX2fU4M9vRWlX4OPJULNXC1nvIeVf4f9w
	u9UEZxHNb+ZYLlwWg2R6hTLjihSe6hY/u63mthcrBga7fKZCAQNnqJA7w8A==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jsk3v0f1v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 09:51:16 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3bba327a527so4770062a91.3
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 01:51:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798192276; x=1798797076; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MHLIjNCecKG3aEf+E1XISd7NmGnOTJJfHuKwFMWNek0=;
        b=fx0hyoAZyKAO/tnwykkFImgZbhWzYg4h804ueOIT0zR5V3vjLeJ6Pye/PSNzt5ZADL
         jEUt0exZT9hZOrmaZjjW7C1A99xHSKfPuprGNTnpsDUXVBZlD52285byTSlKTSagLSeW
         bzmKUckgVmJHMlFnAKtCqG3QJ8dCcPCs1ZUYwTGESbnUnM+AYfFrExictNMijzdkyp9U
         OROHTbzC7B0ppmqlOjUOMFyUb4YBPcknBgDK+lwLU1ZfKThtmILQLNxR0VQmMra/bMEj
         oafcyZolht+uTgAiGKRnovM6zrfkstHL/gaRj9LIHCUs4u7uKrp4VeLJ0j61UfcSgppG
         s34Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798192276; x=1798797076;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MHLIjNCecKG3aEf+E1XISd7NmGnOTJJfHuKwFMWNek0=;
        b=Zmsk8JRL7OXsMWHeWlpOJDZMBPWUKaViAldD42vJ/JpRSYmFS9/8CcbjDqlw702t3Y
         Q/AnHLoXIGIwvSk0QNpV06clGKyOzY1F0QbEch2b5lJqZ0vnEesJD7ROM0czkC8tJDiY
         cSqiMcJzPZJw93dM4xF2PLZlVAsJGKqn3VHlTDO5SmOH80JPG56WnFDLNlys8u37kKAX
         SQ+SjCbdreh2zI2UNmy44iTdJR+HIjyL7vZ/wmStvKEqm00IvaitL3KYmX8dNTjVdXC9
         3UPdv6Rje7tNBlHajQyKsJmr8rbzaoWYWKTNP7BlTy6LAyXW0JRHKa2MQsuX0nGFcIeB
         pzUw==
X-Forwarded-Encrypted: i=1; AL+hErHUoHL+8luU4s1BVlqPK047CKTZp1hH5u5yRM1XyYyJnWrmLdYrRJq1g8xvFv5oXZKlRsaRKEEKoDK6a1E=@vger.kernel.org
X-Gm-Message-State: AB4q+uFS31vuLGVjKf9KICg8ca7JvcAz2pnrFMkKq9WAxuB++IruH11j
	CHfh3FKyPYY/YC7sjbXwIrPUDX8W/0HXCwXJAe7i1G9eNGRRFiB4Id1TCoKTX+Kz5CBt5dBJ7HV
	CV+CsMcD4sRPGdOgOIJ0Ssa1gkLoOkmkm7G5HBg3jywocbx8/BlRw+ZTje8PsG8xwBqc=
X-Gm-Gg: AZFdTZesTnB+kbNY9ZfTzO+eJjXpQW08TiE02bWPVERqbp0Xwh8Wgi9NkXi/50ZJgB5
	0U+TtYcaYHiqJ/iBF4kc+7p1zy21qa/Cb0R7uWOi1EWfF5GIcNC0+lfLSmCFYi4CRHk/OTXGOiO
	iL/aDioWcZoGoHwdAn5HXmEQmKL4lQs2srYGokINLVejuxpGCQaGNXwWm3LqSAm4f3Ya5Ks2Ore
	D3HRLb5xsm88sW3p6fuAvW93OPp6+PALeUpEPVQmMdRt2bTvBVy5aUmBHTW0PGj/KOdLpi5VN82
	KHBmIw6XmFPz+ralFDd5vbLcinjHBMQ6DQI4P3tYGS3QTjSEGSXhWhMjNamOizHE5Z4AdkBr8nn
	aR0X2qxgpCkE2yK3hVKp9i9v9jT6uqwng1YNXxAnUnAVGDtJDmWv0O3+uaARO5uqanXyassR4jD
	1mr5E=
X-Received: by 2002:a17:90b:1c86:b0:3ac:ffb8:183b with SMTP id 98e67ed59e1d1-3bbbb7e08cdmr9492171a91.51.1798192275525;
        Fri, 25 Dec 2026 01:51:15 -0800 (PST)
X-Received: by 2002:a17:90b:1c86:b0:3ac:ffb8:183b with SMTP id 98e67ed59e1d1-3bbbb7e08cdmr9492152a91.51.1798192274931;
        Fri, 25 Dec 2026 01:51:14 -0800 (PST)
Received: from le-cd01-lnx.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbcb53e62asm9765953a91.0.2026.12.25.01.51.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 01:51:14 -0800 (PST)
From: Xin Liu <xin.liu@oss.qualcomm.com>
To: Pragnesh Papaniya <pragnesh.papaniya@oss.qualcomm.com>,
        Sibi Sankar <sibi.sankar@oss.qualcomm.com>
Cc: MyungJoo Ham <myungjoo.ham@samsung.com>,
        Kyungmin Park <kyungmin.park@samsung.com>,
        Chanwoo Choi <cw00.choi@samsung.com>, linux-arm-msm@vger.kernel.org,
        linux-pm@vger.kernel.org, arm-scmi@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH RFC] PM / devfreq: qcom-memlat: Forward the min/max frequency limits to CPUCP
Date: Fri, 25 Dec 2026 17:51:04 +0800
Message-ID: <20261225095104.1698370-1-xin.liu@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20260724-rfc_v8_scmi_memlat-v1-7-cb732bcff1f4@oss.qualcomm.com>
References: <20260724-rfc_v8_scmi_memlat-v1-7-cb732bcff1f4@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAzOSBTYWx0ZWRfX/OFmWFU9g8Q0
 sPYMD88cyOMdesNq6dRR4uy7iIR8XYFM8ATpQ2t4Mxph4JEd2CpdpRm2q+sq7i59gT54vBSkbf9
 41HdgtZIeN+l3STm3kyTqvy/7j0nXqU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAzOSBTYWx0ZWRfX9+CUEo66C6Xl
 2e2CWyIwzblmDYjAKNPO+hARnop8tccBdT/RBlni34I0oqs4gaoV8JDAPflQccAkqaiiE+w/ImM
 4craiDYWR4KG9ewXphxwgG2zYtfsWQQslGm6IC15pKN9s6aVbeUYHhiW1StLyK/R95lOybm1AB0
 SSfweF+hppxo6WGgOjbKsfg6rJZEkCM5MJtDPGGT0AOjYqB7ggnJdWWJ8424ErD3a8qW88LCkYg
 ZkV9p1gQwS1QTJr0CmBP9h6upIK+z596Go4C+W3TD3AdLvv771LLGnwyPQdoAm2xExj5pRyxsBs
 n2rDhBtG9OKJ3rT44my7nAbfe0o5WeWnmrlWr9umxlP9oZ/b9iffn6lboc2C+fHq/aAaAB/X6rv
 7Jlk7PXNlVV3FtG23U5fhu2U2rvC1JXREAe8mICrbB6k78TGRcIbl32zCFBVhRk1IWoyAiYv/4n
 1AuRSjqfQzhLJeNb/1w==
X-Proofpoint-ORIG-GUID: MYM0ln9J6FvZZBX98OTwlEYq1imIMEA3
X-Authority-Analysis: v=2.4 cv=Ho3jiETS c=1 sm=1 tr=0 ts=6b2e3c94 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=lIvcCPt06OcV87SJfBAA:9 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-GUID: MYM0ln9J6FvZZBX98OTwlEYq1imIMEA3
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 bulkscore=0 suspectscore=0 adultscore=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250039

The memlat buses use the remote governor, which only tracks the frequency
CPUCP picks. For TRACK_REMOTE governors devfreq_set_target() never calls
into the driver, so a write to /sys/class/devfreq/{ddr,llcc}/min_freq or
max_freq, or any other dev_pm_qos frequency request on the device, is
accepted and never reaches CPUCP. devfreq still clamps the tracked value
to the new limits and reports it in trans_stat, the trace event and the
transition notifiers as if the bus had switched.

On Hamoa (x1e80100), writing the DDR max_freq (4224000000) to min_freq
leaves cur_freq moving between 200 and 547 MHz. The only way left to hold
a DDR floor, e.g. for a latency sensitive workload whose memory accesses
stall behind display scanout while DDR runs low, is to send
MEMLAT_SET_MIN_FREQ by hand through the SCMI raw interface.

Register DEV_PM_QOS_MIN_FREQUENCY and DEV_PM_QOS_MAX_FREQUENCY notifiers
on the bus device once its devfreq device is added. On a change, compute
the effective range the way devfreq_get_freq_range() does, within the
memory_range of the SoC and with the floor never above the ceiling, and
send it to every monitor of the bus with MEMLAT_SET_MIN_FREQ and
MEMLAT_SET_MAX_FREQ, as configure_cpucp_mon() does at probe. The ceiling
is raised before the floor and the floor lowered before the ceiling, so
CPUCP never sees floor > ceiling; limits that did not change are not sent
again. The notifiers are removed, and the work cancelled, in
scmi_qcom_memlat_teardown() before the devfreq device.

DDR_QOS is left alone: it takes a 0/1 level, which the kHz based PM QoS
limits cannot express.

The limits are rounded to OPPs of the bus, the floor up and the ceiling
down, as a ->target() based driver would end up: CPUCP votes the floor as
given, and a frequency outside the OPP table cannot be accounted in
trans_stat, which logs "Couldn't update frequency transition information"
over and over. They are sent from a work item on the unbound workqueue,
as cpufreq does for its QoS limits, so that a burst of changes is
coalesced into fewer updates, the last one with the latest values, the
PM QoS update does not wait for CPUCP and isolated CPUs are left alone.
The work is also queued once the notifiers are registered, for limits
requested before that.

Signed-off-by: Xin Liu <xin.liu@oss.qualcomm.com>
---

Notes:
    On top of v8, patch 07/10. Not meant to be merged on its own: please fold
    it into the next revision if the approach is fine, or tell me how you
    would rather handle user limits on the memlat buses.
    
    Testing
    =======
    
    Hamoa IoT EVK (x1e80100), next-20260723 with v8 01-10, without and with
    this patch and "PM / devfreq: Do not clamp the frequency tracked from a
    remote agent" (sent as a reply to 05/10). cur_freq read 5 times, 200 ms
    apart; load is 8 x "dd if=/dev/zero of=/dev/null bs=32M".
    
                              v8 alone              v8 + both patches
      ddr (200..4224 MHz)
      min_freq 4224 MHz       200/547 MHz,          4224 x5, trans_stat
                              trans_stat *4224      *4224 (20 of 20 reads)
      min_freq 2414 MHz       547/2092 MHz          2736 x5 (next OPP up)
      (between OPPs)
      load, no limit          not run               4224 x5
      max_freq 1555 MHz       2092 x3 (idle)        1555 x5 under load
      min 4224 > max 1555     not run               1555 x5 under load
      "Couldn't update ..."   22 in about 2 s       0
    
      llcc (300..1066 MHz)
      min_freq 1066 MHz       not run               1066 x5, *1066
      min_freq 869.5 MHz      not run               933 x5 (next OPP up)
      (between OPPs)
      load, no limit          not run               1066 x5
      max_freq 600 MHz        not run               600 x5 under load
      min 1066 > max 600      not run               600 x5 under load
      "Couldn't update ..."   not run               0
    
    Writing the same limit again sends nothing; a burst of writes is
    coalesced by the work item into fewer updates, the last one with the
    latest values.
    
    Open question
    =============
    
    With a min_freq that is not an OPP, devfreq itself logs "Couldn't update
    frequency transition information": its own PM QoS notifier runs first
    and clamps the frequency CPUCP reports to the raw user value, which is
    not in freq_table. For a TRACK_REMOTE governor the tracked value is a
    measurement; should devfreq_update_target() leave it unclamped (patches
    05/06), or round the user limits to OPPs? The patch sent as a reply to
    05/10 does the former; the "v8 + both patches" column above has it.

 drivers/devfreq/scmi-qcom-memlat-devfreq.c | 182 +++++++++++++++++++++
 1 file changed, 182 insertions(+)

diff --git a/drivers/devfreq/scmi-qcom-memlat-devfreq.c b/drivers/devfreq/scmi-qcom-memlat-devfreq.c
index 9ca85b2f4c1a..857a1a769cf8 100644
--- a/drivers/devfreq/scmi-qcom-memlat-devfreq.c
+++ b/drivers/devfreq/scmi-qcom-memlat-devfreq.c
@@ -13,9 +13,11 @@
 #include <linux/module.h>
 #include <linux/of.h>
 #include <linux/pm_opp.h>
+#include <linux/pm_qos.h>
 #include <linux/scmi_protocol.h>
 #include <linux/scmi_qcom_protocol.h>
 #include <linux/units.h>
+#include <linux/workqueue.h>
 
 /* CPUCP AMU event indices programmed into the common/group event maps. */
 #define MEMLAT_EV_CPU_CYCLES		0
@@ -234,6 +236,12 @@ struct scmi_qcom_memory_info {
 	struct faux_device *fdev;
 	struct scmi_protocol_handle *ph;
 	const struct qcom_generic_ext_ops *ops;
+	struct notifier_block nb_min;
+	struct notifier_block nb_max;
+	struct work_struct qos_work;
+	u32 qos_min_freq_khz;
+	u32 qos_max_freq_khz;
+	bool qos_notifiers;
 };
 
 struct scmi_qcom_memlat_info {
@@ -1114,6 +1122,173 @@ static int scmi_qcom_devfreq_get_cur_freq(struct device *dev, unsigned long *fre
 	return 0;
 }
 
+static int memlat_set_limit(struct scmi_qcom_memory_info *memory, u32 param_id,
+			    u32 *cur_khz, u32 khz)
+{
+	const struct scmi_qcom_memory_cfg *cfg = memory->cfg;
+	struct scalar_param_msg scalar = {};
+	int ret, i;
+
+	if (*cur_khz == khz)
+		return 0;
+
+	scalar.hw_type = cpu_to_le32(cfg->memory_type);
+	scalar.val = cpu_to_le32(khz);
+	for (i = 0; i < cfg->monitor_cnt; i++) {
+		scalar.mon_idx = cpu_to_le32(i);
+		ret = memory->ops->set_param(memory->ph, &scalar, sizeof(scalar),
+					     MEMLAT_ALGO_STR, param_id);
+		if (ret < 0)
+			return ret;
+	}
+
+	*cur_khz = khz;
+
+	return 0;
+}
+
+/* Round kHz to an OPP of the bus: up for a floor, down for a ceiling */
+static u32 memlat_round_khz(struct device *dev, u32 khz, bool up)
+{
+	unsigned long hz = (unsigned long)khz * HZ_PER_KHZ;
+	struct dev_pm_opp *opp;
+
+	opp = up ? dev_pm_opp_find_freq_ceil(dev, &hz) : dev_pm_opp_find_freq_floor(dev, &hz);
+	if (IS_ERR(opp))
+		return khz;
+	dev_pm_opp_put(opp);
+
+	return hz / HZ_PER_KHZ;
+}
+
+/*
+ * The remote governor only tracks the frequency CPUCP picks, so devfreq never
+ * calls into the driver when the min_freq/max_freq limits of the device change
+ * (sysfs or any other dev_pm_qos request): they were accepted, reported in
+ * trans_stat, and had no effect. Forward the effective limits to CPUCP as the
+ * floor and the ceiling of every monitor of this memory bus, on OPPs of the
+ * bus, as a ->target() based driver would end up.
+ */
+static int memlat_apply_qos(struct scmi_qcom_memory_info *memory)
+{
+	const struct scmi_qcom_memory_range *range = &memory->cfg->memory_range;
+	struct device *dev = &memory->fdev->dev;
+	s32 qos_min, qos_max;
+	u32 min_khz, max_khz;
+	int ret;
+
+	qos_min = dev_pm_qos_read_value(dev, DEV_PM_QOS_MIN_FREQUENCY);
+	qos_max = dev_pm_qos_read_value(dev, DEV_PM_QOS_MAX_FREQUENCY);
+
+	/* As devfreq_get_freq_range(): the floor never goes above the ceiling */
+	max_khz = range->max_freq_khz;
+	if (qos_max != PM_QOS_MAX_FREQUENCY_DEFAULT_VALUE)
+		max_khz = clamp_t(u32, qos_max, range->min_freq_khz, range->max_freq_khz);
+	min_khz = clamp_t(u32, qos_min, range->min_freq_khz, max_khz);
+	max_khz = memlat_round_khz(dev, max_khz, false);
+	min_khz = min_t(u32, memlat_round_khz(dev, min_khz, true), max_khz);
+
+	/* Raise the ceiling first and lower the floor first: floor <= ceiling throughout */
+	if (max_khz > memory->qos_max_freq_khz) {
+		ret = memlat_set_limit(memory, MEMLAT_SET_MAX_FREQ,
+				       &memory->qos_max_freq_khz, max_khz);
+		if (!ret)
+			ret = memlat_set_limit(memory, MEMLAT_SET_MIN_FREQ,
+					       &memory->qos_min_freq_khz, min_khz);
+	} else {
+		ret = memlat_set_limit(memory, MEMLAT_SET_MIN_FREQ,
+				       &memory->qos_min_freq_khz, min_khz);
+		if (!ret)
+			ret = memlat_set_limit(memory, MEMLAT_SET_MAX_FREQ,
+					       &memory->qos_max_freq_khz, max_khz);
+	}
+
+	return ret;
+}
+
+/*
+ * Applied from a work item, as cpufreq does for its QoS limits: a burst of
+ * limit changes is coalesced into fewer updates, the last one with the
+ * latest values, instead of a burst of SCMI messages, and the PM QoS update
+ * does not wait for CPUCP. Queued on the unbound workqueue, so that it stays
+ * off isolated CPUs. A work item never runs concurrently with itself.
+ */
+static void memlat_qos_work(struct work_struct *work)
+{
+	struct scmi_qcom_memory_info *memory =
+		container_of(work, struct scmi_qcom_memory_info, qos_work);
+	int ret;
+
+	ret = memlat_apply_qos(memory);
+	if (ret < 0)
+		dev_err(&memory->fdev->dev, "failed to set the frequency limits on CPUCP: %d\n",
+			ret);
+}
+
+static int memlat_qos_min_notify(struct notifier_block *nb, unsigned long val, void *ptr)
+{
+	queue_work(system_dfl_wq,
+		   &container_of(nb, struct scmi_qcom_memory_info, nb_min)->qos_work);
+
+	return NOTIFY_OK;
+}
+
+static int memlat_qos_max_notify(struct notifier_block *nb, unsigned long val, void *ptr)
+{
+	queue_work(system_dfl_wq,
+		   &container_of(nb, struct scmi_qcom_memory_info, nb_max)->qos_work);
+
+	return NOTIFY_OK;
+}
+
+static int memlat_add_qos_notifiers(struct scmi_qcom_memory_info *memory)
+{
+	const struct scmi_qcom_memory_range *range = &memory->cfg->memory_range;
+	struct device *dev = &memory->fdev->dev;
+	int ret;
+
+	/* DDR_QOS takes a 0/1 level, which the kHz based PM QoS limits cannot express */
+	if (range->max_freq_khz <= 1)
+		return 0;
+
+	/* What configure_cpucp_mon() has set on every monitor */
+	memory->qos_min_freq_khz = range->min_freq_khz;
+	memory->qos_max_freq_khz = range->max_freq_khz;
+	INIT_WORK(&memory->qos_work, memlat_qos_work);
+
+	memory->nb_min.notifier_call = memlat_qos_min_notify;
+	ret = dev_pm_qos_add_notifier(dev, &memory->nb_min, DEV_PM_QOS_MIN_FREQUENCY);
+	if (ret)
+		return ret;
+
+	memory->nb_max.notifier_call = memlat_qos_max_notify;
+	ret = dev_pm_qos_add_notifier(dev, &memory->nb_max, DEV_PM_QOS_MAX_FREQUENCY);
+	if (ret) {
+		dev_pm_qos_remove_notifier(dev, &memory->nb_min, DEV_PM_QOS_MIN_FREQUENCY);
+		return ret;
+	}
+
+	memory->qos_notifiers = true;
+
+	/* Limits requested before the notifiers were registered */
+	queue_work(system_dfl_wq, &memory->qos_work);
+
+	return 0;
+}
+
+static void memlat_remove_qos_notifiers(struct scmi_qcom_memory_info *memory)
+{
+	struct device *dev = &memory->fdev->dev;
+
+	if (!memory->qos_notifiers)
+		return;
+
+	dev_pm_qos_remove_notifier(dev, &memory->nb_max, DEV_PM_QOS_MAX_FREQUENCY);
+	dev_pm_qos_remove_notifier(dev, &memory->nb_min, DEV_PM_QOS_MIN_FREQUENCY);
+	cancel_work_sync(&memory->qos_work);
+	memory->qos_notifiers = false;
+}
+
 static void scmi_qcom_memlat_teardown(struct scmi_qcom_memlat_info *info)
 {
 	for (int i = 0; i < info->memory_cnt; i++) {
@@ -1122,6 +1297,7 @@ static void scmi_qcom_memlat_teardown(struct scmi_qcom_memlat_info *info)
 		if (!memory || !memory->fdev)
 			continue;
 
+		memlat_remove_qos_notifiers(memory);
 		if (memory->devfreq)
 			devfreq_remove_device(memory->devfreq);
 		dev_pm_opp_remove_all_dynamic(&memory->fdev->dev);
@@ -1197,6 +1373,12 @@ static int scmi_qcom_memlat_configure_events(struct scmi_device *sdev,
 			ops->stop_activity(ph, NULL, 0, MEMLAT_ALGO_STR, MEMLAT_STOP_TIMER);
 			return dev_err_probe(&sdev->dev, ret, "failed to add devfreq device\n");
 		}
+
+		ret = memlat_add_qos_notifiers(memory);
+		if (ret) {
+			ops->stop_activity(ph, NULL, 0, MEMLAT_ALGO_STR, MEMLAT_STOP_TIMER);
+			return dev_err_probe(&sdev->dev, ret, "failed to add PM QoS notifiers\n");
+		}
 	}
 
 	return 0;
-- 
2.43.0

