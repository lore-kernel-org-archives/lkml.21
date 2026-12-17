Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518288;
	b=nQ8/Q9FBKoXEN5FrbpqoEO/DPgiYkeHyRIULD0EGjyhdBxtGm1scBL8DsKRyKNdjoWTs
	 jy6s6bm/hLbdIHr+eCqI8cjFaqtWdpfRM37AvuAKr+d11ZQXawpfKw7CW6heT9qUkLFow
	 gvDwZuA4R3gVb5qn39u1GbbbNk1nnQLNcSIw1mBvZUJ64TBFkcq2mfoYZ5R7aeN6qkFBG
	 EbxjCfGjPvqm9k1wupGhEiniZsETT1Uja7gMC2ap7CtVYbDzyhGxde7Hot1Q1Y5TZ9GCk
	 m579872XGybuT8eeSteWFkC5SSgkEfxC+iOgPL7eKysI4/gsEGpLWAGDfdpnT5b/Xww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518288;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+z3zYXDNXffJDeJ7dLVNXolvQ3Z9PPO/8RBww1KfqHo=;
	b=vJ3XiFRTuahIv6w3kajItTnBrL6tAfZwC+DwObV1ipVAIbhDIxG39+Ftt/9LcuhWWmm3
	 JGnq4QC8kNJbHKMMGkCsBlIHT8dWWLE5DMXjwFSyuPMTDpnjVkzq/982ZvGgevoPa4jp5
	 1Ju1P4F4P0Ub69b+IThX8QzqpFJ7u/N+XMsaqnUrKV96CHbUSHtBAMrSt81NyQr1QPhrq
	 to6qiiuDNbuqY/YhOAaPjsNvVZsln6vxyQ4w52iNTyWZwDrLOlBY8GsTzL3xHXChpnJ9o
	 X20UPzt+l2zeHR4wQ8ZaEbWbrJBgHiQlQIRBjiSvg0Vml8WfU18El/yok3u+j3iOjQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FM2iVmip;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MLf1Vi3g;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C127606A32D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:38:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C127606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FM2iVmip;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MLf1Vi3g
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQQwu1322427
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:38:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=+z3zYXDNXffJDeJ7dLVNXo
	lvQ3Z9PPO/8RBww1KfqHo=; b=FM2iVmipkz1UZ7RmgM9U5b4+t1oBU5qD7zbC6V
	MM6Agw1maYCJ8Xm1NSD/QusBmlRUjQv4SyW9kPkZRFleQNKb5kzXm43yNWzImiKc
	zzruxHbo/Mbo3K5c2VbtNmWY9OGLAfFf18VQwveUZcPVF5m0Ao9Ck/ugnk3rYoKy
	ud6CWmqfsZ3zkI5E9/z6KbOpTAnksT8K7P1xV2hwuZpk+CLJuEY2okqQqP3afDWb
	X8BHv15iMYoqWdYU6feqO0yI8ubcsMIHHtxeHeJan54aGmLv+2r2w3DKXh+EWaxb
	7G18jpTlKsGzniZrDEWtBFoibBe7AW7//UI6tJRYSRV5owrA==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmcveh6vj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:38:07 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-386c3309469so1167576eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 06:38:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797518287; x=1798123087; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+z3zYXDNXffJDeJ7dLVNXolvQ3Z9PPO/8RBww1KfqHo=;
        b=MLf1Vi3gFzCQXW3UOo3ktiTtP4GtX/1vZDbErfV9Xy28n8YUACHfbFTaJhcmPAB93l
         f7Sc5JerHL4b9RfLVfGUzF3n5HHZ9pLRHjJ+rSSJ1W+cinwANWT3IaMQes0r6spm5bSN
         8mt9HW1ug0v2UcW2+IMdud158H7JZ5/7+xUyqir5bitYabI7LdiExYWTZFpP6sg7H+/m
         5VXxmszhrx6FyPLhZV1vgeicU4E2GhU3vy0CBsBtpjmrxvD9pmCgvIkf3Vf4xaNdBI7D
         gWYD67NArgd9KkBXASJzuhPxLDuUUCxLTdj76coqWYFQIYwTzSFoPXqCG4e7DGF9pvMV
         leRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797518287; x=1798123087;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+z3zYXDNXffJDeJ7dLVNXolvQ3Z9PPO/8RBww1KfqHo=;
        b=ffx6OZqREyx/bb8+uF9RtwCdQ8JNh5BWkZtdcJTdZu2T0fNLsh/L9M0o1FjWftrkMs
         5vpCDEM/l5c+rbAklJMLzPbE+2LyFR4blJjZ5zh8D4VT76gXGayF6BxMFyCtnmM62J5r
         yC5SxpAv+B2XHQQFcqBP6oROegxsjzpl5WBr3sgMEmvjlTRcZ7iaLtG25CE9rZzB6Ml2
         WSq/kHxjsef3wMRd/G/UBf1MBev3/Dh3uut+1GxgHoAxwZdetqhQwpQu0ffFoBGVWiIS
         UQYgsLM537fKfVzwrVy6j3lRzeGeBR1bSPV66hSwsrqs3f06I8vsV0zawx4RyQN/xnBn
         sNLQ==
X-Forwarded-Encrypted: i=1; AL+hErFctTDCAlUn9zOsBhLtz6AjbQ/Azz5vJIWjCIAZwaYAbl2BI4ixs25gkTuatbkBJ2IqHQS4UCanp3My6zY=@vger.kernel.org
X-Gm-Message-State: AB4q+uH9FSyVvFzm2sfjPyYxX081DAAxBGWlbhruB2ITH6g/CUkiMi6y
	xm8ItbDMr5hIrOILkAJ9GKYziUD5TDkmYe1YuUMtOUTqkMTCViCrOnpX+kFeSh7Za/8EvW1YHt2
	VpyoTypDdUfshYGIpkrfcCF4sKWNxzjQ+FrBPCLhVrcaszjwrLv9+E4M08+qtwSPdBH4=
X-Gm-Gg: AZFdTZd2e57fUrZy18dupufVloCBh6xdEU7huz1kxdGpcDZrKDzrT0OHw0Syf2hoQ14
	deGZxDbRcK+hCa1TiCJsdj8dBsnZQ1jkpyWFTd9f57uIWcvPpLCrt3xfmLwvz8exqXImtl+ZpLU
	R86IwQ1XdVuycbC2ARb6XjrL0eaO6mz/TFO1QIHu5XuC70iFDR7LI6VqsgOeVJyfnMvHqVMryK/
	0srhQlezrnFHwe/AC9H6mFRxYWmDpDJMlghYlMjokIkP2mgpsNbKPf/lqtOFLy+XiQYG2JTrZpN
	DwRIYlB17RsaVsDNg/LfreRnH3Or4hDEdCdubvk9oyPiKfeBO+bNxn9mnzPV63MPNVdMCI5uuVi
	7b17RORGBnT0mu5Q/CXiEub8R2njbV+UnxGQAaVJeigRTBpzDQxVX7YrLxcDb8yRQxhZO9KOuUk
	YUPeHqjx9u9t1NEVwjdjDNwFCQghzyE+ooW1w=
X-Received: by 2002:a05:701a:cb94:10b0:1b7:7e58:2643 with SMTP id a92af1059eb24-1bc086fd2d4mr1814911c88.14.1797518286584;
        Thu, 17 Dec 2026 06:38:06 -0800 (PST)
X-Received: by 2002:a05:701a:cb94:10b0:1b7:7e58:2643 with SMTP id a92af1059eb24-1bc086fd2d4mr1814881c88.14.1797518285984;
        Thu, 17 Dec 2026 06:38:05 -0800 (PST)
Received: from hu-jinlmao-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841be541sm18094635c88.10.2026.12.17.06.38.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 06:38:05 -0800 (PST)
From: Jinlong Mao <jinlong.mao@oss.qualcomm.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>,
        James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>,
        Alexander Shishkin <alexander.shishkin@linux.intel.com>,
        coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org
Cc: Mao Jinlong <jinlong.mao@oss.qualcomm.com>, tingwei.zhang@oss.qualcomm.com,
        jie.gan@oss.qualcomm.com
Subject: [PATCH v11 0/5] Add Qualcomm extended CTI support
Date: Thu, 17 Dec 2026 06:37:52 -0800
Message-Id: <20261217143757.1367045-1-jinlong.mao@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1OCBTYWx0ZWRfXyrN377ckKHKd
 UJVQjExgayf5TMgMZ6v02C4P+fkNA+ZrPOZjYBP1kCJAFduvpL00Xn3caDxjKHfzUFF8FqXdZSV
 bDH8u5PIuOqa7RkIYfX225FZB2j6Sj8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1OCBTYWx0ZWRfX8yyAbhUgom3E
 gCNdMHCSyW8iUpIrEDD3O7mS5+gl1HqPO384CgyFXlV6UtQst3IFIc9fweyI39+rjeiVjRUG0Vd
 KffsuQkiU6kWGdLQa2owBiutU6S/0JwKwHkbTFaukk2y5LEG2xDsZh+IZqQvbTx+lQsF4a0ennt
 s3Yr71a9I/3kHzzyoGrgqmRzG7eYr6GPP6tE8IvZI8igwWJF/AulR0h61pi9wD4Ki5a5sHZefig
 aYjJoyj17VFjptHnR+5VrZmCX9bpkFw+NK1RURsGnWVz7frLm6t2gz2qf5JkVBnvCPX2P24XV4O
 zwOahk3S8gKCycn4FVp1tUJd5yT393NOp+qSSINBG797+QzighqbRUnXwV7OQqPtIWSv3d2xJte
 G/g0RN1GTXni2RsYgQKnpFMjzcAfNZd+JrkAMPl8h000yPU6d0VkHXcsNrRDSrOT/ir8DCrHZ2q
 jD7YgL2tZKeizAchN2g==
X-Authority-Analysis: v=2.4 cv=TpNzFzXh c=1 sm=1 tr=0 ts=6b23f3cf cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=COk6AnOGAAAA:8 a=jC_dHazF1ionUiSTUcYA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=scEy_gLbYbu1JhEsrz4S:22
 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-GUID: Z3UgUxAbH1OW5DN4fo_-WNAEGo9c25iQ
X-Proofpoint-ORIG-GUID: Z3UgUxAbH1OW5DN4fo_-WNAEGo9c25iQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 bulkscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 impostorscore=0 malwarescore=0 adultscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170058

From: Mao Jinlong <jinlong.mao@oss.qualcomm.com>

The Qualcomm extended CTI is a heavily parameterized version of ARM’s
CSCTI. It allows a debugger to send to trigger events to a processor or to
send a trigger event to one or more processors when a trigger event occurs
on another processor on the same SoC, or even between SoCs.

Qualcomm extended CTI supports up to 128 triggers. And some of the register
offsets are changed.

The commands to configure CTI triggers are the same as ARM's CTI.

Changes in v10:
1. rebase on top of linux-next-20260609.
2. patch 1: Add a bounds check in cti_allocate_trig_con() to guard
   against in_sigs / out_sigs exceeding nr_trig_max; carry forward
   Reviewed-by tag from v8/v9.
3. patch 2: Move __reg_addr(), cti_read/write_single_reg() helpers into
   coresight-cti.h as static inlines; add cti_read/write_single_reg_index()
   variants.
4. patch 3: Replace the direct CLAIMSET clear-to-zero with thin wrapper
   helpers (cti_claim_device, cti_disclaim_device_unlocked,
   cti_clear_self_claim_tag) that early-return when is_qcom_cti is set,
   bypassing claim operations entirely for Qualcomm CTIs. Fold qcom-cti.h
   into coresight-cti.h
5. patch 4: Add Reviewed-by tag.
6. patch 5: New patch. Document the banked trigger status and integration
   test registers added in patch 4 (triginstatus[1-3], trigoutstatus[1-3],
   ittrigin[1-3], ittrigout[1-3], ittrigoutack[1-3], ittriginack[1-3]).
   Also document the previously undocumented base integration test
   registers (itctrl, itchin, itchinack, ittrigin, ittriginack, itchout,
   itchoutack, ittrigout, ittrigoutack) introduced in kernel 5.7.

Change in v10:
1. Add QCOM_CTIINOUTEN_MAX to avoid creating a lot of unneeded/unused registers for ARM
standard CTI.
2. Update kernel version in sysfs-bus-coresight-devices-cti

Link to V10 - https://lore.kernel.org/all/20260615-extended_cti-v10-0-1c1694b6d8ed@oss.qualcomm.com/

Changes in v9:
1. rebase on top of linux-next-20260518.
2. patch 2: Replace the "encode index into offset high bits" scheme with a cleaner
   __reg_addr(drvdata, off, index) helper; update cti_read/write_single_reg() to
   take separate off and index arguments; add u32 index field to cs_off_attribute
   (moved to coresight-priv.h); drop CTI_REG_SET/GET/CLR_NR macros and
   <linux/bitfield.h>; update commit subject accordingly.
3. patch 4: Add three index-aware sysfs macros (coresight_cti_reg_index,
   _rw_index, _wo_index); replace string-matching visibility logic with
   cs_off_attribute.index field check;
Link to v8 - https://lore.kernel.org/all/20260426-extended-cti-v8-0-23b900a4902f@oss.qualcomm.com/

Changes in v8:
1. Rebased on top of linux-next-20260424.
2. patch 1: Use devm_bitmap_zalloc() with nr_trig_max instead of per-connection
   signal counts; add bitmap_zalloc() for filter trigger group.
3. patch 2: Add #include <linux/bitfield.h>; move CTIINOUTEN_MAX expansion
   to patch3.
4. patch 3: wrap CLAIMSET clear with CS_UNLOCK/CS_LOCK; move CTIINOUTEN_MAX
   to 128 here with comment; fix macro alignment in qcom-cti.h.
5. patch 4: Make qcom_suffix_registers[] static.
Link to v7 - https://lore.kernel.org/all/20260325-extended_cti-v7-0-bb406005089f@oss.qualcomm.com/

Changes in v7:
1. Split the extended CTI support into smaller, logically independent
   patches to improve reviewability.
2. Removed the dual offset-array based register access used in v6 for
   standard and Qualcomm CTIs. Register addressing is now unified through
   a single code path by encoding the register index together with the base
   offset and applying variant-specific translation at the final MMIO
   access point. 
3. Removed ext_reg_sel, extend the CTI sysfs interface to expose banked 
   register instances on Qualcomm CTIs only. Numbered sysfs nodes are
   hidden on standard ARM CTIs, and on Qualcomm CTIs their visibility is
   derived from nr_trig_max (32 triggers per bank), ensuring that only
   registers backed by hardware are exposed.
Link to v6 - https://lore.kernel.org/all/20251202-extended_cti-v6-0-ab68bb15c4f5@oss.qualcomm.com/

Changes in v6:
1. Rename regs_idx to ext_reg_sel and add information in documentation
   file.
2. Reset CLAIMSET to zero for qcom-cti during probe.
3. Retrieve idx value under spinlock.
4. Use yearless copyright for qcom-cti.h.
Link to v5 - https://lore.kernel.org/all/20251020-extended_cti-v5-0-6f193da2d467@oss.qualcomm.com/

Changes in v5:
1. Move common part in qcom-cti.h to coresight-cti.h.
2. Convert trigger usage fields to dynamic bitmaps and arrays.
3. Fix holes in struct cti_config to save some space.
4. Revert the previous changes related to the claim tag in
   cti_enable/disable_hw.
Link to v4 - https://lore.kernel.org/linux-arm-msm/20250902-extended_cti-v4-1-7677de04b416@oss.qualcomm.com/

Changes in v4:
1. Read the DEVARCH registers to identify Qualcomm CTI.
2. Add a reg_idx node, and refactor the coresight_cti_reg_show() and
coresight_cti_reg_store() functions accordingly.
3. The register offsets specific to Qualcomm CTI are moved to qcom_cti.h.
Link to v3 - https://lore.kernel.org/linux-arm-msm/20250722081405.2947294-1-quic_jinlmao@quicinc.com/

Changes in v3:
1. Rename is_extended_cti() to of_is_extended_cti().
2. Add the missing 'i' when write the CTI trigger registers.
3. Convert the multi-line output in sysfs to single line.
4. Initialize offset arrays using designated initializer.
Link to V2 - https://lore.kernel.org/all/20250429071841.1158315-3-quic_jinlmao@quicinc.com/

Changes in V2:
1. Add enum for compatible items.
2. Move offset arrays to coresight-cti-core

Yingchao Deng (5):
  coresight: cti: Convert trigger usage
  coresight: cti: use __reg_addr() helper for register access
  coresight: cti: add Qualcomm extended CTI identification and quirks
  coresight: cti: expose banked sysfs registers for Qualcomm extended
    CTI
  coresight: cti: document banked and missing base CTI sysfs registers

 .../testing/sysfs-bus-coresight-devices-cti   |  90 ++++++++++
 .../hwtracing/coresight/coresight-cti-core.c  | 168 +++++++++++++-----
 .../coresight/coresight-cti-platform.c        |  26 ++-
 .../hwtracing/coresight/coresight-cti-sysfs.c |  89 ++++++++--
 drivers/hwtracing/coresight/coresight-cti.h   | 127 +++++++++++--
 drivers/hwtracing/coresight/coresight-priv.h  |   4 +-
 6 files changed, 422 insertions(+), 82 deletions(-)

-- 
2.43.0

