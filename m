Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139118;
	b=DBRn+YheZNPL0E/wb+iUBxeDNoRwqhyKCosNGZRVKbwA9Ka/jIZtRsQ4Qeg8fPkiHPCG
	 fRXICRf0jKx2xAhMkqBqv6EnulHfceGiWvCFUY1DqB7Cm7xiC+i8Xv8ykNjA/bwipB1mX
	 eHsPR2Pc++dnZ1wLjKZ/rF5/yTNpn5GZbQKRWzO9ril2c7UawY0lmA43gGQqywPDShKUK
	 rg+EBzM9SEEVMeZVUrVuFskhpudceu0zpRzWf9XoRTtBXQTaRjhZC2y2+ysjzHKQo8LeR
	 /QG2dz1TssKgIu74jMXGZ+ZfZYLrQjl6GefKaVUsW6gdp8eh6gP7qLinKzHcz66yW9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139118;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=mn8ZR1jij3ezicmi0CQJJyKVSd0MQXH0x18COIksDMM=;
	b=DUFesve8hzb+wtVTwH1COIM7cIIJ7iy4bbFceL745NsG3wnypsQ7PdhiHlIZxjVk2YIK
	 0sS7dVL7HHRE7/MdnstcY3exHkBgb+mObUYh90kZj/oB3PFsWY0wsz1tG51Xk/UwZ+kzX
	 mYnWiEF2eylU4ejL9cLexyNKsQWZQWQNmLhkKWIISLTAMTH7IRamc92iR/Th4YRecSV9X
	 8FtJvScC0Q1uhLQyfvzVQrWL4SPUYuXCVzLmModOQBGiBYNhXD2L0WrD7z3gjB7elxWQM
	 +Gy9GHeMuMHan8QgOIMh+dCuBQ1U8ZuObefgtWsot/KyvUN+YLQzSNOAPO9UD//2s3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OaOQXKZv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jDMF119S;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FBF2606A322
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 15:31:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FBF2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OaOQXKZv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jDMF119S
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6tfh1079620
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 15:31:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=mn8ZR1jij3ezicmi0CQJJy
	KVSd0MQXH0x18COIksDMM=; b=OaOQXKZvqn2hH3FBgV4RWteosLi8/V7n7RrdOB
	JfKdMGUVRRec/4JZMuIAFLniwNw7R/Y0mt8c3k9qoTxXCRYj/A3reGgqKh5cbVSp
	8eQeE5Yoh4yCeZSVcKBqOKOX9pcACvetsJ9edvLxFqBTvhAmDq4HdXjLHarkw2Gf
	7aS7OY7P95FUmIHV8RR7RAKr70u+ob4yet5ITAh7Bvi+BCUBZBGoh6vTqX26q1T+
	dirYA/zNMFDihOSlxiwbR9qlWUUy5qKaruKWAkM9LiuDGqw5CP8PoOrZ/O6WtGgL
	adqAhkCS1BiqgWotJ/caQr5piycqrAxFUuBgAKRfY5oRZabA==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qth2ghg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 15:31:57 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-386a0f79047so13174369eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 07:31:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139117; x=1796743917; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=mn8ZR1jij3ezicmi0CQJJyKVSd0MQXH0x18COIksDMM=;
        b=jDMF119SmkLtXt3FyL0frahYclefuJWNPlh2o8DbdMtFpF8cT7EMR68a9UiC7U9cf4
         Bp/4XHsSi6qatdNgsPPOTQu1SnQzsVUvTeV0wRA/vuofR8WeDB4st3VwRiApVxkYrQrW
         zQiL6paIxguLAEenZJZLOghmKhrAClDMb9aUWjtRUn+zyMwbsOSauIf5ZpqEQBvvn3mU
         ihpUFhgPIz61ZUcvW0sKvfJnDNN3U4F5RwLWRaNDNFFTPrvZ1a0W+IfumTmJ5C0gGzeI
         9kNrAJ1cgHfQKCHvvBq16Ig+WZmQ7L/OQ27ts4ioQskrxRFuqOjCZWxRKnsjPXAyTMnu
         TIFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139117; x=1796743917;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mn8ZR1jij3ezicmi0CQJJyKVSd0MQXH0x18COIksDMM=;
        b=eFtuSxFyCyZqyEajCAFBJf55OchfyqFeoUihWTPvL78Qi64/REh2z+bQn2mbX5dIv0
         QXPdVlZjLc9KdZkEzoDlKXjhWdtLu24ZJwJT9C0IRO9i7iYPjUBGsflqYm5ST8JSIk5E
         B05PO1VY+w+LIjMdF2LLXrXdv1C/6WsuyCDiV4tF8U7OgFNqze8irz/mA/eidO0FQxOi
         ol7b0U4NuYssunTQb/NkNuSwImsjrcfE1Xf4bscx/MaoPBRXgIRvb1m4Q4uk7keLNor0
         o9IPDOX09EwpL/UC6vBiJm2dhC7Wh5zhneTQh/noWPo6T/0DPXPTnUnBBO7D7nF6SGU/
         3bhQ==
X-Forwarded-Encrypted: i=1; AL+hErHoiC5rv3USQBH/xHVGpeLx9aYRv+RnwztFpLeVLAUPE22vJA3VDsdheYXs3xjq/qghMU6ifttcZGPsQvs=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Svnr0V2TvODaUNo/t3bks5lTCWjLjZwtqj4Ow3aybimSTnMY+
	RtDRY4H8xf+/NfgGX+izh2sAoRJqkURjpKTI9Dq9IqY0kFIbnVvgT1w2MzhZuaTEZKS3O77O4fS
	qKr4ungNCi4bMUxJSoixz7Xy6OceIY+6X0bRhAjhmGQ3YlabE9z1HVq/5hP4E/Xcjwp0=
X-Gm-Gg: AZFdTZevhuRd+4e4U8kiQqPW9bo4SlZN7jb92o4BDqw5agNOzxPe6ab69DR8ZSYE7d8
	lTzeAUL8o514NivJtnt4h2RWVFBbyxID7QmrA2E41QCVhl+DDzcI58rvVs9nnQD30xuHKbZTYaQ
	oXsIcmgDRElpFGgw+H22+Rlcc+9lwXu5s11vGJd+B+pBvPTNUinXVstav6A+AtQ5lWHC4WPBble
	1aWy6BHf49FTWHRhW2btd6XdM0MOCPBSq7X2TrKKph+QQfJ5w95uVR9B/On+vhtuaalcsTXQkMy
	vD0yRWstUW0zJbH/fQHQxLDXFjyWUU0/jG6ryHCAU8SKYIAb5PC0wkRFxzNWI79s+D3nu9ULmR8
	OoAFIKoCIgYDaulcAqfiUV5Q4xN6ICDMD3RczLpZT8hgKwcZE0F93n7os9RCfXUSRLahPIvqfih
	SEfFDt
X-Received: by 2002:a05:7300:dd08:b0:386:ce6a:b256 with SMTP id 5a478bee46e88-386ce6ab415mr21138669eec.7.1796139116419;
        Tue, 01 Dec 2026 07:31:56 -0800 (PST)
X-Received: by 2002:a05:7300:dd08:b0:386:ce6a:b256 with SMTP id 5a478bee46e88-386ce6ab415mr21138623eec.7.1796139115633;
        Tue, 01 Dec 2026 07:31:55 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm188496439eec.3.2026.12.01.07.31.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:31:55 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Subject: [PATCH v5 00/21] iommu/arm-smmu: Add interconnect bandwidth voting
 support
Date: Tue, 01 Dec 2026 21:01:30 +0530
Message-Id: <20261201-smmu_interconnect_addition-v5-0-4d22c4b85e30@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAFLoDmsC/42NywrCMBREf0WyNiVtmj5c+R9SSh5XG7GJJmlRS
 v/dpC4FcTNwYObMgjw4DR4ddgtyMGuvrYnA9jskB24ugLWKjApSVITlFfbjOPXaBHDSGgMy9Fw
 pHeIMq5ZVNaMMWlWjKLg7OOvnJj91H/aTuMZNMqbGoH2w7rW9z2XqbUd5XpBfR3OJCZZcNACNA
 CLo0XqfPSZ+k3YcsxhJ/rdJACWsqGibq/bb1K3r+gYh2pJWJwEAAA==
X-Change-ID: 20260516-smmu_interconnect_addition-d9567535e9d7
To: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Val Packett <val@packett.cool>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796139108; l=8902;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=quCcDRTivDOghCf10qm/UK5+sKNeL8aqlD2KNFuHtqc=;
 b=lXroko2ZfDXT99kZ7cii44qk8ikwX3I3qxIN2GcP9bx6+VVFfv5P0X63BDEmNGh3/VQ3l4205
 k005+wH5cKcBSlCnjzH9YoeG8VYSzQpMHTC/7Ed+DAzqP/dXnphrhdc
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Proofpoint-ORIG-GUID: i979NjjB6yUKEi-ugszsrCcBXN2U_o7P
X-Proofpoint-GUID: i979NjjB6yUKEi-ugszsrCcBXN2U_o7P
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfXw406yWUtPYRX
 987d6Iv9qoTpbJpZzvicV36krc73yQr7pTzfcJWBtS+9OkOJ0+tUDKkMQZvBm38csDsCmZUaOdy
 cCwiPvYUDubwngRbYb3eog3GGTtMJc4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfXzEx5ZeBk36mx
 +N+mkdF7DseS/O30oR7fABL7L4UuG+KszXP2Jc3aHMUKHpcFXGjPJ/LyHdeFEVt12xQRTYD97wU
 gXOMqjd52eHcNvGtZRLs9snrsCf/+5dr08pi/x65AMyAcCjNH3LtIseeWXYzMzXvc2TGsB+gdNW
 qgcj+EdPerHHHa4nOO7GspU9m+puycdMCL0wuVwusunsb+XAWrOE1Ff+22fX96aNPGn0W+LFd80
 D6SlH5tfTA9zGc2qH9tN+oFZ+h+vLI0aRae+/XMnJekScmb4hCu9cERibSwztVldVBQyRp1PHRf
 VFl+AwFLZusl1ZLOWHwdsLBbUMjwH74KnobrPfxHJSNw9sOxIzxD5/Xf1QwmZZ/C7urskkkJs2j
 U3LkUtC50H21K/5eTWVfEUS9IReaVb9GyGDJgxAdMeEwLW2wU0d6GkEqOjb6URCha44Tz8jy+Da
 KEAOpts4RKS6wmzj5zg==
X-Authority-Analysis: v=2.4 cv=MLn1C8Zl c=1 sm=1 tr=0 ts=6b0ee86d cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=XLp-2bVmR4r6Ik0PVnMA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 suspectscore=0 clxscore=1015 malwarescore=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010061

On Qualcomm platforms using the ARM MMU-500 as the adreno SMMU,
the GPU TCU is a separate hardware block with its own AXI master
port (alm_gpu_tcu) on GEM_NOC, independent of the GPU rendering
data ports. Without an explicit interconnect bandwidth vote, the
GEM_NOC path to DDR can be left unvoted during sleep/wakeup
transitions while the TCU is still active, causing intermittent
SMMU register access failures and SError aborts.

On earlier platforms using QSMMU (SMMU-v2), the TCU is integrated
inside the SMMU block and shares the GPU data AXI port, so no
independent vote is required.

This series adds interconnect bandwidth voting support to the
arm-smmu driver for all Qualcomm platforms using qcom,smmu-500
as the adreno SMMU, starting from SM8150 (Snapdragon 855) where
this topology was introduced.

Changes in v5:
- arm-smmu: Fix runtime_suspend() clock ordering: call impl->runtime_suspend()
  before clk_bulk_disable() so that if icc_set_bw() fails the clocks remain
  enabled and the device stays in a consistent active state.  Mirror fix
  applied to the shutdown path. (sashiko-bot)
- arm-smmu: Fix probe error paths after impl->runtime_resume() succeeds:
  convert bare 'return err' exits to 'goto err_impl_suspend' so that probe
  failures cleanly release the ICC vote and disable+unprepare clocks. (sashiko-bot)
- arm64: dts: qcom: lemans: Move interconnects to lemans-embedded.dtsi
  where gem_noc and mc_virt are defined; fixes build failures for targets
  using lemans-gearvm.dtsi (SCMI-managed, RPMh interconnect absent). (sashiko-bot)
- arm64: dts: qcom: eliza: Add GEM_NOC interconnect for adreno SMMU (Abel).
- Link to v4 RESEND: https://lore.kernel.org/all/20261120-smmu_interconnect_addition-v4-0-be30526391d9@oss.qualcomm.com/

Changes in v4 RESEND:
- Fixed accidental gfx-mem interconnect-names field removal on some
  platforms during rebase.
- Link to v4: https://lore.kernel.org/all/20261120-smmu_interconnect_addition-v4-0-cab8ee8be0b3@oss.qualcomm.com/

Changes in v4:
- dt-bindings: Changed interconnect constraint from items:-based
  compatible matching to allOf/contains: approach as requested by
  Dmitry Baryshkov. The new form matches any compatible string
  combination that contains both qcom,smmu-500 and qcom,adreno-smmu,
  rather than enumerating specific compatible strings, making the
  constraint future-proof.
- iommu/arm-smmu: Moved qcom_adreno_smmu_icc_init() into a function
  pointer hook icc_init in qcom_smmu_match_data as requested by
  Dmitry Baryshkov. The init is dispatched via data->icc_init() in
  qcom_smmu_create(), keeping the hook architecture consistent with
  other Qualcomm impl callbacks.
- iommu/arm-smmu: Replaced #include <linux/interconnect.h> in
  arm-smmu-qcom.h with a forward declaration struct icc_path; as
  requested by Dmitry Baryshkov, to avoid propagating the full
  interconnect header to all includers.
- DTS: Extended platform coverage from 4 (kodiak, lemans, monaco,
  talos) to 18 platforms, adding sm8150, sm8250, sm8350, sc8180x,
  sc8280xp, sm8450, sm8550, sm8650, hamoa, kaanapali, glymur, milos,
  hawi, and sar2130p. Note: glymur uses hsc_noc/MASTER_GPU_TCU
  instead of gem_noc; sm8550 and sm8650 use MASTER_GFX3D instead of
  MASTER_GPU_TCU.
- DTS: Kept QCOM_ICC_TAG_ALWAYS (not changed to QCOM_ICC_TAG_ACTIVE_ONLY
  as initially discussed). The GPU TCU is a separate AXI master on
  GEM_NOC that may fetch page tables from DDR during CPU sleep while
  the GPU remains powered. Using TAG_ALWAYS ensures the interconnect
  vote is held across both active and sleep states, preventing the
  vote from being dropped before the SMMU is fully powered down.
- Link to v3: https://lore.kernel.org/r/20260706-smmu_interconnect_addition-v3-0-afdca0125a65@oss.qualcomm.com

Changes in v3:
- iommu/arm-smmu: Moved ICC voting from generic arm-smmu.c to
  Qualcomm-specific arm-smmu-qcom.c via new runtime_resume and
  runtime_suspend hooks in struct arm_smmu_impl, as suggested by
  Konrad Dybcio.
- iommu/arm-smmu: Moved icc_path from arm_smmu_device to
  qcom_smmu to keep Qualcomm-specific fields out of the generic
  driver.
- iommu/arm-smmu: Restructured arm_smmu_icc_get() error path to
  exit early on success as suggested by Dmitry Baryshkov.
- iommu/arm-smmu: Dropped if (smmu->icc_path) guards from
  icc_enable/disable since icc_set_bw() handles NULL path safely.
- iommu/arm-smmu: Changed WARN_ON() to WARN_ON_ONCE() and
  propagate error code to callers.
- iommu/arm-smmu: Changed ARM_SMMU_ICC_PEAK_BW_HIGH from 1000
  to 1 kBps as a minimal keep-alive vote.
- Link to v2: https://lore.kernel.org/r/20260526-smmu_interconnect_addition-v2-0-2a6d8ca30d63@oss.qualcomm.com

Changes in v2:
- dt-bindings: Cleaned up 'interconnects' property description --
  removed "Optional" prefix and driver implementation details as
  flagged by Krzysztof Kozlowski.
- dt-bindings: Added allOf conditional using 'items' to restrict the
  'interconnects' property to Adreno SMMU nodes only (qcom,adreno-smmu
  with qcom,qcs615-smmu-500, qcom,qcs8300-smmu-500,
  qcom,sa8775p-smmu-500 or qcom,sc7280-smmu-500 compatible), so
  non-Adreno SMMU nodes on the same SoC cannot use this property.
- Added DTS patches for kodiak, lemans, monaco and talos to add
  the GEM_NOC interconnect path for the adreno_smmu node on each
  platform.
- Link to v1: https://lore.kernel.org/all/20260516-smmu_interconnect_addition-v1-0-f889d933f5c1@oss.qualcomm.com/

Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
---
Bibek Kumar Patro (21):
      dt-bindings: iommu: arm,smmu: Document interconnects property
      iommu/arm-smmu: Add interconnect bandwidth voting support
      arm64: dts: qcom: kodiak: Add GEM_NOC interconnect for adreno SMMU
      arm64: dts: qcom: lemans: Add GEM_NOC interconnect for adreno SMMU
      arm64: dts: qcom: monaco: Add GEM_NOC interconnect for adreno SMMU
      arm64: dts: qcom: talos: Add GEM_NOC interconnect for adreno SMMU
      arm64: dts: qcom: sm8150: Add GEM_NOC interconnect for adreno SMMU
      arm64: dts: qcom: sm8250: Add GEM_NOC interconnect for adreno SMMU
      arm64: dts: qcom: sm8350: Add GEM_NOC interconnect for adreno SMMU
      arm64: dts: qcom: sc8180x: Add GEM_NOC interconnect for adreno SMMU
      arm64: dts: qcom: sc8280xp: Add GEM_NOC interconnect for adreno SMMU
      arm64: dts: qcom: sm8450: Add GEM_NOC interconnect for adreno SMMU
      arm64: dts: qcom: sm8550: Add GEM_NOC interconnect for adreno SMMU
      arm64: dts: qcom: sm8650: Add GEM_NOC interconnect for adreno SMMU
      arm64: dts: qcom: hamoa: Add GEM_NOC interconnect for adreno SMMU
      arm64: dts: qcom: kaanapali: Add GEM_NOC interconnect for adreno SMMU
      arm64: dts: qcom: glymur: Add HSC_NOC interconnect for adreno SMMU
      arm64: dts: qcom: milos: Add GEM_NOC interconnect for adreno SMMU
      arm64: dts: qcom: hawi: Add GEM_NOC interconnect for adreno SMMU
      arm64: dts: qcom: sar2130p: Add GEM_NOC interconnect for adreno SMMU
      arm64: dts: qcom: eliza: Add GEM_NOC interconnect for adreno SMMU

 .../devicetree/bindings/iommu/arm,smmu.yaml        | 25 +++++++++
 arch/arm64/boot/dts/qcom/eliza.dtsi                |  2 +
 arch/arm64/boot/dts/qcom/glymur.dtsi               |  2 +
 arch/arm64/boot/dts/qcom/hamoa.dtsi                |  2 +
 arch/arm64/boot/dts/qcom/hawi.dtsi                 |  2 +
 arch/arm64/boot/dts/qcom/kaanapali.dtsi            |  2 +
 arch/arm64/boot/dts/qcom/kodiak.dtsi               |  2 +
 arch/arm64/boot/dts/qcom/lemans-embedded.dtsi      |  2 +
 arch/arm64/boot/dts/qcom/milos.dtsi                |  2 +
 arch/arm64/boot/dts/qcom/monaco.dtsi               |  2 +
 arch/arm64/boot/dts/qcom/sar2130p.dtsi             |  2 +
 arch/arm64/boot/dts/qcom/sc8180x.dtsi              |  2 +
 arch/arm64/boot/dts/qcom/sc8280xp.dtsi             |  2 +
 arch/arm64/boot/dts/qcom/sm8150.dtsi               |  2 +
 arch/arm64/boot/dts/qcom/sm8250.dtsi               |  2 +
 arch/arm64/boot/dts/qcom/sm8350.dtsi               |  2 +
 arch/arm64/boot/dts/qcom/sm8450.dtsi               |  2 +
 arch/arm64/boot/dts/qcom/sm8550.dtsi               |  2 +
 arch/arm64/boot/dts/qcom/sm8650.dtsi               |  2 +
 arch/arm64/boot/dts/qcom/talos.dtsi                |  2 +
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c         | 50 ++++++++++++++++++
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom.h         |  4 ++
 drivers/iommu/arm/arm-smmu/arm-smmu.c              | 61 ++++++++++++++++++----
 drivers/iommu/arm/arm-smmu/arm-smmu.h              |  2 +
 24 files changed, 169 insertions(+), 11 deletions(-)
---
base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
change-id: 20260516-smmu_interconnect_addition-d9567535e9d7

Best regards,
--  
Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>

