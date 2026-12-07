Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660251;
	b=t9Z+FHkLif9CgzJMuLF8NFOIjy5j3h6bxvS1YqWkgaujjbkWbz3di6Li2EnMA1rmKOtn
	 eRt2ErJgE2a+jU2xnetCfkRQ2pGDAyz0ZZ3SOVRC2M8cvn8GlM/fYenze98nyJqSZwQZs
	 0whoZHKTuVVmdD927l0/XPXRqExVrRfeBt2u5fMd6rayZ2xdm2GgH6ar0qtmGFUUcQcqt
	 EKPACZk1o/ud1O1WpowN3ZEx+iL4UqMiiX7b3CiQO2xe1RsLX6Koovx0Uhhc7w90jf6OR
	 YCrlKGKGs3eskYH7fsUI6HBlrazSn3U4gwcM3ZirUy8lVNdn1Z/qfpBTioqcPjIUpNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660251;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=MosQpms5ZqedkDt5LNxaWPR3yc51sJzZfNPel1TPBd0=;
	b=T7QL7XUJ7/CgE45tVB1P4r2BoLoPaZWWpqHfy4PGpi5r8SDaZyLMGT4NUStwbxROTpS2
	 WsKa9DRFnDE1K4sKjJG+IUh0R0jAdJj+ok0J+LIxBzWFT3W99QIPMKVqknqAelfkRsI11
	 IIegfrYlab0SsSVD40CKQnDg+aqs0NBt6/ZcOGx0aYnJ4pMlSuXf9qfGCwH3PzYv9eUjB
	 lOkMYVOj3ZioJqUnKKL3UexmiiLJfDwRnRz0P/x5koZqRlMl/yYG/NeYt9AXmUqcaj2eF
	 bAqfIEFoAtWmJ/EQKvt7mMlPSywqXrBhQPZpGbs3dv8qdO0+n/F6hpoia5uADAtsJ4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oJFSHiGm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y1OINMYK;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6BEB606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 16:17:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6BEB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oJFSHiGm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y1OINMYK
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7FVFB32201808
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 16:17:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=MosQpms5ZqedkDt5LNxaWP
	R3yc51sJzZfNPel1TPBd0=; b=oJFSHiGm6b04O0nuPeYZVWe4EikklIYEuk3bgi
	Sv3nGT1noEfGyPETq548AbjoDxaM+DMISDkcAIPzRRnKtSukpv6qxPqbfMbbof8d
	Yewk4p9vs2dfcGY+GBTnGLRGb2HezrxGe1QpVt8EVTdJG3lJ7BjUeNn3j59ng/nE
	p7NjgyLMQ0UxDVMtMcRYVKmS4k16KGI0TmFpWuItoJgIJh61MThhBlulIohblG/f
	nt/v91YZ9oUs1m/M48Pwo5AhgPFElWDdChib3O9bv/vnPLu4ueMA091HMFqQnK6n
	BcU1K3FWD87KYHUlA0DOCwgtOyvpgu8laSG1VyXiKxjjug6Q==
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com [209.85.128.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtqshebv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 16:17:29 +0000 (GMT)
Received: by mail-yw1-f200.google.com with SMTP id 00721157ae682-8b5f6a28d54so53318717b3.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 08:17:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796660249; x=1797265049; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=MosQpms5ZqedkDt5LNxaWPR3yc51sJzZfNPel1TPBd0=;
        b=Y1OINMYK1/ro1F2mX0ytdvPgbqWWw8bX0BDi+ZKh3+n0OZCTCoVkGqBUg6dsmW6bk3
         wNTG4mRqP9eWC1OesbkkLnMYb2F97q+Yrrj29CmVSyRGXSd07lEe8C9saC3y7UB+R2M6
         mIyC3vZ1pCWWFSuS+nTMxV4wGCLF5L8irh8xsJzRQgmdf94BYayVoVhsIpyG9MaUlm9/
         KiYBBlFvJyNS8DJicHdEiICehMGaaWkqtWoaH1HX8dc83WGzE0xk+7cwd2W1TDCVe/v0
         QNQ8eOwB7aShq6f68AFJNc0L3M2nMPbgy3DQNoVm/usPPLc00J9w5YhQ1PP7BXRf2IOT
         F54w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796660249; x=1797265049;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=MosQpms5ZqedkDt5LNxaWPR3yc51sJzZfNPel1TPBd0=;
        b=XCEHbVRVOdWLeamm108O/qFp38b7DEXxmdUOkKIPe1E7qRQDI726bXg+7IcM8a2Zhy
         FFkeqYG7rYFnkzmI698A7XALCkt5pZGkh5norpYl+63iBGcXUxnlzv+H375POVImnnik
         fSfSUHNv0SbdxTAruRAST4jAEXk0E7qItXeGbIxXxFZ2ileM9VjQaJ0mkdK84zPjRdzn
         WzFwb9L89+3iV6oikLxCQ4+g1oaC3lEeet5JT8MWxJhkFvgZVCoIAgCmEEexEDsmdX9I
         mPZU+9w8q/AFYMlgJEd/CKPj54PPxK9GJWbrKFARBSAkebyD1t80QafFQQF3wW1DHv1c
         Wr9Q==
X-Forwarded-Encrypted: i=1; AL+hErG3J/594Y9Sc3DM41OUfUjR1xPMDSU4QYLbdzNCrmccU16FsDoQcPVkkSenHtr73OTR8mXuZkRJFrqZh0g=@vger.kernel.org
X-Gm-Message-State: AB4q+uHAz51LZ2wRToRmyr/5jNH+u+R+AwwfqUySAXe/lI7qh0nw/PM0
	5kIMMdMh2267r0CHkt/egXDcKu4Hunc+/l+a68VpcqWnFutoDn6Fu7S62lHLmxPdr3xudqlDQnT
	ZWdB+FMfmYm/InY6QJqnkmHyCKCoHR7SXox4sM/E4/nO+B2OEk7a0H1+Ht7oUdwtiEgU=
X-Gm-Gg: AZFdTZd/750s3nr2slZcbcDVNLBWOJmZBszYK36w62TfpNE2GyRBuop7Nl451qbGeYz
	EEeFxzAnGyCaQJxy22wBojJ8u+R1wRXOdRvty6fQJ0eeZZRY8k83yKsSkLJ2j73pT62sqoduh3C
	K3Gs0nwlrtb+UUEMNAuHkYIQx5UkiytneVd+8OAZIr7IDr6t1ZbiKQQzYsM4+t9HbY+OoWB0bdv
	PpPKYk3rPjmBj6vbCeFayPztNzkSLvv1qyKX9ZdMGwyOv62zkALwGWNxFH/mIGuKxxeZFN7ZTn5
	5Yi/cXEmMUXJlqE1n20+XXPdR5uQAbIHWWZbC7Uk9Xx3O+eaewOmMBqF9qftKWjzQWnuvyW0eGV
	g1A40xSq7UyemETGhOd1wNkK4mBzJG3XhsP/E4of2TSYSTgYTbnhKrN4=
X-Received: by 2002:a05:690c:9b0b:b0:8b5:341:a109 with SMTP id 00721157ae682-8b660d5dc2fmr42624457b3.52.1796660248595;
        Mon, 07 Dec 2026 08:17:28 -0800 (PST)
X-Received: by 2002:a05:690c:9b0b:b0:8b5:341:a109 with SMTP id 00721157ae682-8b660d5dc2fmr42624327b3.52.1796660247950;
        Mon, 07 Dec 2026 08:17:27 -0800 (PST)
Received: from [127.0.1.1] ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2886f6sm319068605e9.8.2026.12.07.08.17.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:17:27 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
Subject: [PATCH RFC 0/2] remoteproc: qcom: pas: Handle the remote
 processors across hibernation
Date: Mon, 07 Dec 2026 18:17:13 +0200
Message-Id: <20261207-b4-remoteproc-qcom-pas-hibernation-v1-0-86f0c1345aeb@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/y2Oyw7CIBBFf6WZtSQwtihuTfwAt6YLBkbFpKUCN
 SaN/y4+lvfm3McCmVPgDLtmgcSPkEMcq1CrBtzVjhcWwVcNKFEriWtBrUg8xMJTik7cXRzEZLO
 4BuI02lLjomu1w7WXZFhBLZoSn8PzO3KC42EP/c/MM93YlU/9H0t8n+uF8mfJZhZ1YQhl16AhJ
 lQOlfV2g3KjDRJ6bc6u23rnVectaTbQv15vcv/tzdcAAAA=
X-Change-ID: 20261023-b4-remoteproc-qcom-pas-hibernation-546c23d0b9e1
To: Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Danilo Krummrich <dakr@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>, Birk Skyum <birk.skyum@pm.me>,
        driver-core@lists.linux.dev, linux-pm@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        linux-kernel@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=3145;
 i=abel.vesa@oss.qualcomm.com; h=from:subject:message-id;
 bh=DQzC2T7ZzjlcrZMRjI4oxPzc2TW+Ttl4v8p8Fmb/TUU=;
 b=owEBbQKS/ZANAwAKARtfRMkAlRVWAcsmYgBrFtwTpgETyY5/HB6aL4yrhGqELVq4UsP/V643u
 pyS3F3Pv5CJAjMEAAEKAB0WIQRO8+4RTnqPKsqn0bgbX0TJAJUVVgUCaxbcEwAKCRAbX0TJAJUV
 ViIOD/9xKVbP42eUn11Bzg5r7JpyQXFATmDGRwgPCTuiZk79nWvWOOF8e6GS9SgxFPSl2JaZD0M
 MDZKPnSKG1cEzFXz1XeE8C5ly9lJ+FIdTOutGBXwsR1YjvYCqNjmcah/2u+4Mn+VpdnaKKa1+lg
 chdpVlHjeF3dqKy6fFRpBGsDqV2EaAi8z5HEDBUk2hS0gyKphoNzKwRy9k6mAQmkLqaeUKGssky
 nwSK1aLPVurKAUTbw8Yivn6VuQPY8jQJxKMrWaRDFVKvBYUIDu81jmBY+c5SOgVd/aINp4ReHOd
 atHPOXuunRFvcq/truWdADIT7JTCBnQn49N2WfGoT34QgPxrogc7inIB/skM5+guhimqQyDu33M
 sU4ohxfNedk04gGVhTuYpH3aL8R32N4KFisX587f7QNo0pg5kQv4kqo+1GemkKjYt9EJ8fJJy5F
 3gJXSvdGL3DIAsexbz27T+ZtFOAe6K56TpGdar9SDo9lIFeiyTtBqxwKdWHlvZ1fixrWLJ7UOT7
 RNT3e7KPuHeFdX3Ni338hx80zHUCoodz4q9BzGKTEX4Ams713HrVUqWyeAh0ivDBF0EU8+4r1+6
 unev/pkNbc7tyeD9ywXm47efvZb+ulTgpwswOk9mqIzFMMC9BjSFSOvPs6Yj/d1+lPnjW7pet6o
 O8eVeOYTAbR9CLQ==
X-Developer-Key: i=abel.vesa@oss.qualcomm.com; a=openpgp;
 fpr=6AFF162D57F4223A8770EF5AF7BF214136F41FAE
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1NCBTYWx0ZWRfX6HUjYVTrDBEK
 hUAYWgzUrsk+9f4lOMQSRPg9/LTgAMAkTxom6Cj4zBjC3aNW8qHxh94UrN7yEQ4cnOBGpxsIWeb
 Lq7Ep4BRbczjzavFkOr3Nxda5XTeftk=
X-Authority-Analysis: v=2.4 cv=SJfXx+vH c=1 sm=1 tr=0 ts=6b16dc19 cx=c_pps
 a=NMvoxGxYzVyQPkMeJjVPKg==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=vNNW9D6zRpuwPAGVfsEA:9 a=QEXdDO2ut3YA:10
 a=kLokIza1BN8a-hAJ3hfR:22
X-Proofpoint-ORIG-GUID: N_a5Ad6cPWPBpkmOGz7917c1xUqUnpQP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1NCBTYWx0ZWRfX2sC79tJFRHJL
 ZAJpvAjfK0ckvopRAN7CypDrqhy5dxSa6a5Cn+Zb9LPSCYYg6C0MJ9pZi6UG5++uWSCqTv7Dc/x
 9RBRY2NNGNRPlmhoPSL92AM/vCUQapvYJATw0pXV7kHjK0nVqsrlCcpY4f6bfrzDE13oi23e1ar
 CA/TZ0kFccihW5ki+YHF+DJKbtaHgJ6aFKyZVz1LturDTdpl9XXeBNXlJBL9h/e6hGOE2Zk8xZ7
 SKMwzNI627WTILpEgCAnkZ4AIgyq3MZgwKDdLU1aPbcGWrlBiobh9h4QRUdO2KRGq445E7tTe5o
 kbr+vDbtFydNJihK1NPgQRbTrfMHrFEKQZ3MMuw4j1rvyOeAFgEP9LNLSKrxWpuIpL4StS9BdwQ
 nhUBVI2Hx4zm5UDMcBfetqF3PtFCDmU4YeMWk6KflI2OmAmqbz19eO7lFjZewuu1aj5SFVqBUfx
 jkU9Eo45a0/3V0sxgSQ==
X-Proofpoint-GUID: N_a5Ad6cPWPBpkmOGz7917c1xUqUnpQP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 adultscore=0 malwarescore=0 lowpriorityscore=0 phishscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070054

The remote processors do not survive a hibernation: the image is
restored after a power cycle, so the firmware is gone, and the kernel
that loaded the image may have booted some of them again. The restored
remoteproc driver believes they are still running, and everything on
top of them (GLINK, APR/GPR, the audio and the sensor stacks) is left
talking to a firmware that is not there.

Unbind the PAS devices before the image is created, which tears the
consumers down in order through the device links, and bind them again
after the restore, so that the remote processors the kernel starts are
booted from scratch, the ones the bootloader started are attached to
again, and the consumers are probed again. The first patch adds the
detach callback the unbind needs when the remote processor is to be
left running.

This is done from a PM notifier rather than from the PM callbacks of
the devices, as devices cannot be unbound and probed again from those:
probing is blocked for the whole transition.

Two limitations, both about the remote processors the kernel attaches
to and cannot restart, like the SoCCP on Glymur. Such a processor does
not reset its end of the GLINK transport on a detach, so attaching to
it again only works after a power cycle. That means a hibernation
which is given up on after the remote processors were unbound leaves
it unusable until the next boot, and the kernel that loads the image
must not have attached to it before it starts the restore. Nothing
enforces the latter yet. Ideas on how to deal with both are welcome.

One part of the second patch deserves attention: binding the remote
processors again probes their direct consumers again, but not the
devices that depend on those consumers through a link of their own and
were unbound before their supplier, like the SoundWire controller using
the clocks of a LPASS macro. The driver core does not probe those again
when the supplier comes back, so the patch gives every platform device
that lost its driver along the way another chance. That is a workaround
for a gap in the driver core, and I would rather fix it there if someone
can point me at the right place.

This depends on "soc: qcom: smp2p: Start over after a restore from
hibernation" from Birk Skyum:
https://lore.kernel.org/r/179158127177.70185.5691100900886332545@pm.me

Bjorn has applied it as commit df7a6d730249 on the drivers-for-7.5
branch of
git://git.kernel.org/pub/scm/linux/kernel/git/qcom/linux.git, but it is
not in linux-next yet as of next-20261204, which this series is based
on.

Prepared with help from an LLM-based assistant.

Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
Abel Vesa (2):
      remoteproc: qcom: pas: Add a detach callback
      remoteproc: qcom: pas: Unbind the remote processors across hibernation

 drivers/remoteproc/qcom_q6v5_pas.c | 286 ++++++++++++++++++++++++++++++++++++-
 1 file changed, 284 insertions(+), 2 deletions(-)
---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20261023-b4-remoteproc-qcom-pas-hibernation-546c23d0b9e1

Best regards,
-- 

Abel

