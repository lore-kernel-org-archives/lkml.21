Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796509578;
	b=S09//B3aE9AKrFpYJc3roPhbAJxQl/Psxjdotctiwt+PAPK1vXZcHDhvSQH/BM+fEFPS
	 XYu4F/xARYAvczKVnDkBTvPv4z+gDgmbtEbe+DgEvn3M6sYPOBXwjYoM+RPVCkIi0o6HU
	 HDCfaK/GNfOt7g6EwmtNOgboC4n/ceUUjjlQILal9JCEVxvNdq+M8LrBfCZQLekMV3rr/
	 G67yPOBlrShNWwhH0stWDv5Hyp7VORcTvUW6SADAXRZXeZmA/rYx74lpp+mBBwHmmGRZF
	 /dfgIhv1VM8CJOdal5qF2stKM2CIWh1K6E0x8h2spTpQx0wiWGqUyHc59zszrHA+SMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796509578;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=yMGL68rs4Gr71oEPlhEMg1TpDW2OQ0uOKnlvOK2X8yM=;
	b=TWxIE8RJ05GJ7SoJdeaq2Qniws62vO3Llyr1mrZaZlBdmnhB7J5ysSii/jqUGcT4XxIH
	 4ienwZQ81aWi+KMdQgs9r5UrPo9X/BMFo808EtMMlOD/NDdseKB2rlHhSyD1eSKbdDbcW
	 Ab5BsEpB2P1jqj6NO+ZcfqlcIjalHy4C6IgnP1vnZsJ7/ne82fP1kuJd6+tABDESqPrwS
	 irXrxX1mXoXZhL2ocw9BjWm5kEnt9bktV49tQLzJ0jQZcFhek7tSwfJbcpelYiA1nrKcq
	 6Mz0Jik/vwa//TDx3zTVjQOF81rJGlWcuUzpgy0Yq2xsl84Ry6O1OXyQ6pFopQ+GGNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QMpDV8NW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AuBnDH93;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EFCF606A68D
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 22:26:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EFCF606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QMpDV8NW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AuBnDH93
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B5K6Yb5179904
	for <linux-kernel@vger.kernel.org>; Sat, 5 Dec 2026 22:26:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	yMGL68rs4Gr71oEPlhEMg1TpDW2OQ0uOKnlvOK2X8yM=; b=QMpDV8NWCVt1Jzfr
	Itvad5EHGEZrbCT4tVy5FpCP1vW8kjlnHCgudHCiKd38n7xshS7BwK0g9zYE8Waz
	8f05cSfwon6XjAbIzqRDVHBScjy8skSpQfh+yzObNjKujuuwkairg8TRe2hlx0zD
	s7+JZ/nrzu3CzsGVpRkmUbo4uvBU77HBPCqAsODcVNqZO7kprrvaMaRiQ9dUPE08
	VKHqcGHu5VG2R5WhIqVX28yLqkme2MhfVc5StvyOFNKK+Q4I+6p4x4EJQeiOu002
	7Al4MiEzioJImmt1AgGNlc0cHNvZ/dPsTaUjB8u4SbxEMsmtRYzlqSwKaIpUcSOh
	VX7xxQ==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbpr26mh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 22:26:17 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-92101559a2bso43498666d6.3
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 14:26:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796509576; x=1797114376; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yMGL68rs4Gr71oEPlhEMg1TpDW2OQ0uOKnlvOK2X8yM=;
        b=AuBnDH93gIgX6BTmDEbZVVgYIULi5Y9ZLE/0Sqniw/Rta0FP5OAjg0Z1RADYwv8FwB
         ar/m94Wl5LT8e7IKMPCqz9LXAOynxcyo910efx7nT3sOdjsCzUV/8fKnab1KArOvdYBK
         M6KD4IMJnuIeJ5cjR8SfdxDLD7keNJiAGQlTZWQwLkp4ZhP8nVXwoKgtbQWy+OFiSdbY
         xmBA8HimcDbXxcJX2cZtpCCnUDjzDsQ7sTz4VToeUC2LDWzSLJZAiaM4zLHWoEhWNtO8
         hlT58FXy+avWprSTFItdkK5U3opceDGAGmu5ycuGpT4iLFBzDnQ04V2lv4LkL1kKQxQd
         EaKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796509576; x=1797114376;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yMGL68rs4Gr71oEPlhEMg1TpDW2OQ0uOKnlvOK2X8yM=;
        b=gO31jJJmd7bwn5XsOk6lbNawEVzduFM5NaYBiG3TjSeDtqwOLKyyOIdXj3NuNmz+ZV
         dYjJ4hQkkQmoIdbZYqvwxGgE9dSlyGdXHRj0fUE2sQFloSbdZxTMHLa1tG292IQS1O3v
         g1mBO+kjy1viPLdXyhoe+eHDrROEoOmI+ixtuBKjXm6YgOf2noFMvv0gpftiNimo21Z2
         jiaeMbmQcBu36tbaS0jwswR4MQjMF/LAtDugygtyMx++RR+uDaZkvlkuttljqSBAU/JC
         D17+FwsgIhy7t6dzH/ljXOpSxbtOKK83W864mKaHt4efqLIffpBRdTr4lMzhxYdNe4dX
         BAIQ==
X-Forwarded-Encrypted: i=1; AL+hErHe1+gqUWia8JLSIPLxuUtVnFDolkyJfrVhxZs+W+ye+eUztT6qXs4DGjasxaCaO6jJjQZwdVveLMczHQg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8NWuoOUe4ajJFG5ZWXozcF8NZHYHcxIZx9AVP7ah76ePFJWmOg
	dbcsG2dR1lZND29rL1uk9Ne/TtOGxU9Q2YLcTGJrLVWB5lCb8GempTTjQKp8/APJ7BcQpA8lfmF
	5mGs8Ug+7FN0KuPHDFEaIzSa/Skp967H3Xh1cWvyaXTgcpDxaRaT/vrPihehfSJ7qr5U=
X-Gm-Gg: AZFdTZcIZfa6EV9MAxkkFnAy4jkq2XW8X+FQWj+TDnwnd2qGAUPIHU7tupojbk5PUpv
	4X6JHg0EyHeVL4/YHUwEyEw+Jla1AkYHOkPIv339r5NQ07ocFMw3uDAtvkYottkw7sQTD5ZasYR
	kAAdyFyEucNfjFHNhs422bXW4lMtxy0BrUESg25+xpdUqbGaWgNHbdBBIWxTk3rFT9HcXnO8Xe7
	I26fxQtlX3nhfBLC0b0GtcO5QSBFdBEd17oPhuS3B9QDDdrIfteWmp+KvWxumpu65LBoLFFPzp7
	lzWM6Tb391/tuJ3UleP8ArLtzMAElwrkgv7K7c4exUaAw8g1K1TZ1o5VXhxWkUZi7ONQ3wlNQAA
	rNnEJfMcS7p58wLuZvFIrVD/u5SJnH4mdVbxxc40NKAFKFJash2C5RxI=
X-Received: by 2002:a05:620a:450f:b0:93f:6c67:152d with SMTP id af79cd13be357-94a82de1052mr999542185a.38.1796509576437;
        Sat, 05 Dec 2026 14:26:16 -0800 (PST)
X-Received: by 2002:a05:620a:450f:b0:93f:6c67:152d with SMTP id af79cd13be357-94a82de1052mr999539685a.38.1796509575906;
        Sat, 05 Dec 2026 14:26:15 -0800 (PST)
Received: from [127.0.1.1] ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe06edeb7sm440147035e9.11.2026.12.05.14.26.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 14:26:15 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
Date: Sun, 06 Dec 2026 00:26:08 +0200
Subject: [PATCH 2/2] soc: qcom: mdt_loader: Validate metadata sizes against
 the firmware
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
Message-Id: <20261206-mdt-loader-overflow-v1-2-9bf8e7781247@oss.qualcomm.com>
References: <20261206-mdt-loader-overflow-v1-0-9bf8e7781247@oss.qualcomm.com>
In-Reply-To: <20261206-mdt-loader-overflow-v1-0-9bf8e7781247@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Andy Gross <agross@kernel.org>,
        Jeffrey Hugo <jeffrey.l.hugo@gmail.com>
Cc: Jeff Hugo <jeff.hugo@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=2282;
 i=abel.vesa@oss.qualcomm.com; h=from:subject:message-id;
 bh=hHFTAtx4zJxpWISWQ4CMW7Fp9/QbgW/iuPTwJyNeh8w=;
 b=owEBbQKS/ZANAwAKARtfRMkAlRVWAcsmYgBrFI+CGeNHZwzyry954LgS8qqbx9QHIgDBaJ9F6
 NcDwOMRK6yJAjMEAAEKAB0WIQRO8+4RTnqPKsqn0bgbX0TJAJUVVgUCaxSPggAKCRAbX0TJAJUV
 VqEXD/4mAQD6ZYUgW6FC8rxe+ARy/jswOC1ZOyS/vCWzKCyoOBQwH3fSLEOOAO9SFT8z6/KxsFS
 OKFnE6E7XYfx71yG9itOLAEguRAtgWWE765CNP7gHBUSA5r76zwzqpP5Hasx5NLrRFKt+/tpGx4
 G/rzrMRJ5+tXGlCMkuQ2pUzMVApepc/IrRQWidB/FTi7Wy37xZof9J9In+bAwhTOgSW+24+jDb9
 KhLq8xfsnmZ2qQgq+n2nS9CDVtCAAxNBGNJLRzoUGgv3xjyUBYqcRma7cRTAUQ++rn8FG9l4gJe
 NGFy/FKtafl5PawAM8Rys2c4fbEby49EJFvHQj5dC6nd4lPld4UTYTvKuKOfqUAei6NC9+EOB8Y
 TkruQTGaMfA9/hkqJb1FvKk2XdSG6OtnGvVG2gIb/VaE/VpEYbURkfP6RiMM3epNnP0Pm2rfZ4n
 0rrUeg9RBX5jzlEcFzlVl0wG8L4ZLW4A02l1v5Ug5Vm2QG+xNz6KA3uPOltJ0Sqd/Jt+pNdXSsC
 giOraODRC2tNxUtagPmK6vBU0XCJ4RNLHPOY3Xyt9e6Or9IeYh0AHXnUtQhFuCbOt5NnQH/ry3D
 HxvCR+GFzXOXtXMV9Fp8JXqsAmf1une5Cxwb+CjdBgJOaMKIn4Ezl2YFC4REZS5nKLtbbgrLBeH
 vKrMbsXfeQmCBgg==
X-Developer-Key: i=abel.vesa@oss.qualcomm.com; a=openpgp;
 fpr=6AFF162D57F4223A8770EF5AF7BF214136F41FAE
X-Proofpoint-ORIG-GUID: Z_ydx3SQje-F8agWb0q3HDXWwOf9PaQc
X-Authority-Analysis: v=2.4 cv=Aup7T+9P c=1 sm=1 tr=0 ts=6b148f89 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=CXFSfOTmuniliwQq_n8A:9 a=QEXdDO2ut3YA:10
 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDA4OSBTYWx0ZWRfX3Q/bTsxuXT8X
 mZqKyg9P6Z7c1g1kgBS3PK6/4AGWuLIR0gQ6Elsmgvo5YdSyaAL+mmCUVQED/f5coNjITr5Ha0C
 8a5MTnnOB6BqlWl16fQWmXgvMWOwa/jTbyHtEtSlMqh3FrhDi00BmVT3Xebmy7Cgl7OSUaghDb0
 6q8a7juz8hvX8Xb6hZlxA8MNBZcDB1Xvfw7Gx+/bN7MXUlsL4VCy7806GeSSAw77tnazZvA/9Ce
 Z9uY5haioM1BY/UMFqNvGK+sglYyaxZeCBQOEk57EoQXKjNBu3eU0hcDqKZRx96X9mBCzPJV8M7
 jPLunzaTVgb+6MuW+NvsvgtasldH8wzbvvg+nF87/efo4XMyyMpCJKn6twLwgcM0ay2ScXyIdvl
 VCtdjJruUfKXPaHWpHxibW9NaPvRUnGllG27i1m2BoS0Uz29UZDIZ5ks+SZ1JiQutEOs/kR9pgh
 BPmL3Jb45mPJFvhRhAw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDA4OSBTYWx0ZWRfX1dq6LqMySzyp
 N17QDZy0v2ktAh3F/4WP7t7Ey50FhSGcBXdgTKf2iTop4eDU+A12B0zeSeW8S8AssE8i28TTIjJ
 flrWxbHjJmS1EvxI7/CeZZkaMhn33eE=
X-Proofpoint-GUID: Z_ydx3SQje-F8agWb0q3HDXWwOf9PaQc
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_06,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 lowpriorityscore=0 priorityscore=1501
 spamscore=0 bulkscore=0 malwarescore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612050089

qcom_mdt_read_metadata() copies the ELF header out of the loaded
firmware, using the p_filesz of the first program header as its size,
without checking that the firmware is actually that large. A bogus
p_filesz thus makes the memcpy() read beyond the end of the firmware
buffer.

On 32-bit platforms the size of the metadata buffer, ehdr_size +
hash_size, can also wrap around, resulting in a buffer too small for
the data copied into it. The same goes for the p_offset + hash_size
check deciding whether the hash segment is part of the loaded file,
which can let the memcpy() of the hash segment read out of bounds.

Reject ELF headers that are larger than the firmware, use size_add()
when sizing the metadata buffer and check the hash segment bounds in
64 bits.

Fixes: 498b98e93900 ("soc: qcom: mdt_loader: Support loading non-split images")
Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
 drivers/soc/qcom/mdt_loader.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/soc/qcom/mdt_loader.c b/drivers/soc/qcom/mdt_loader.c
index 0009e9a03e17..b103379a4d12 100644
--- a/drivers/soc/qcom/mdt_loader.c
+++ b/drivers/soc/qcom/mdt_loader.c
@@ -201,7 +201,11 @@ void *qcom_mdt_read_metadata(const struct firmware *fw, size_t *data_len,
 	ehdr_size = phdrs[0].p_filesz;
 	hash_size = phdrs[hash_segment].p_filesz;
 
-	data = kmalloc(ehdr_size + hash_size, GFP_KERNEL);
+	/* The ELF header is always copied from the loaded file */
+	if (ehdr_size > fw->size)
+		return ERR_PTR(-EINVAL);
+
+	data = kmalloc(size_add(ehdr_size, hash_size), GFP_KERNEL);
 	if (!data)
 		return ERR_PTR(-ENOMEM);
 
@@ -212,7 +216,7 @@ void *qcom_mdt_read_metadata(const struct firmware *fw, size_t *data_len,
 		/* Firmware is split and hash is packed following the ELF header */
 		hash_offset = phdrs[0].p_filesz;
 		memcpy(data + ehdr_size, fw->data + hash_offset, hash_size);
-	} else if (phdrs[hash_segment].p_offset + hash_size <= fw->size) {
+	} else if ((u64)phdrs[hash_segment].p_offset + hash_size <= fw->size) {
 		/* Hash is in its own segment, but within the loaded file */
 		hash_offset = phdrs[hash_segment].p_offset;
 		memcpy(data + ehdr_size, fw->data + hash_offset, hash_size);

-- 
2.54.0

