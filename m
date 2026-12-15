Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330329;
	b=nHwV2MhJ9+dCzvR1G0rZCny8HS4VLXtfOHFZYynXlfbhAjVFAtW+dISYU21jK7+gjlxe
	 0s3sbobHS0gPPXCSgRxSDR+JAFBrhr1MnCX9DmmlGjCGBuvni6szOodohQSAHAgJm2y7E
	 pwdUcIuuitVa8UiKIqnYiJY2KWDmjSsH9zPIq4ET3UX5NPmDc9du9q0YTe8kMFeX1+JvE
	 jxpBv6y5ZeH1kSZqQhfn9WkunCOW/mVe0b6/ubTMs/EqaPDcEsAkKVOmld2Lu1qOs9ThZ
	 8Bf9k9ELrANjIxdd7KV8/pBpq3+RYC3AWkwGbMCWa7w5iYoVGhyeG2otqTWVNFbn9MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330329;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=pOzDbFF9egsvNHWG2V+Uqz6fpXAgkk6W8aH8Uh1tDH8=;
	b=l3dPodBMd01l1qYc9losCoLET/AouS58MqEXV2lEplbhJOslCrL7mVx0EgpYcyATvbhw
	 0DssV+W84sK2EyY1CtQutIe+EXt0OgSZh/RzUHz5iWc3Ae1wwd28NuKBJ4ydf9E5KNvis
	 NqUYuq7P5AB9N7aadGgDoVb9JPyKLK79W3XE4r9CFeahK3yNkMgOnoAgvjWs52ih3+p/o
	 QctTvdhYGWgrUtlDNw4EuxF4MXI7mvABgpWULd8IFWk3k48emZ+D2IrZqdxQMfqe20Fac
	 Qw3W43rfUFCYUY5rhRDwRuPpOThLXaM2KQq7tGfl6BHM62LNYAt+ozwV5Qkg3r6lcmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WA9XP3Vw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E833P90t;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC8B0606A6A3
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:25:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC8B0606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WA9XP3Vw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E833P90t
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF7U1XJ2433713
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:25:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pOzDbFF9egsvNHWG2V+Uqz6fpXAgkk6W8aH8Uh1tDH8=; b=WA9XP3Vwzrg/lmPJ
	KEAmvo3yFp3F9Hyb/Iryrgi+7sylmEHP454IQAqSEAP1/PVNjSh2U5eV3QONh2YT
	AbKrA4wo3d5X/Tz9JTiL88u42fPVHV6Vy5yCD5jkZSuVAmz0ndgqQZFNZguByFlX
	PhPI+SxQLMijQfzeRvqOFrOMWzrVqSTZyCl4IeLnH/RLyqrk64Gp2skMweMNCE3q
	gHqAM6eUQb0anwncr07k/1c4Fyb0GZqZcjWYcABpd1NYmUb52E/ZvsPGnTm1Pf1E
	Alha3EGcwgGTWY7deo1MHyCeUPl+ViGdxdtqwgD8lyzjVJUeweN3EEfHptTcjMxg
	aBXvwQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e0st8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:25:27 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55bb7f70b06so14849641cf.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 02:25:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797330327; x=1797935127; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pOzDbFF9egsvNHWG2V+Uqz6fpXAgkk6W8aH8Uh1tDH8=;
        b=E833P90tkrAOZwqYzDMnKQ6vDij3xlcD7vXntOWpPIV3uHYUWDuCvnyy1Da8ZnzdOT
         q7zFDivcghxYZVYXpdvb7Ep1P24IdMBRxvTg57IKxne9uNWkZ8w2NwVDqhlEhY0lF3wO
         zThGZ0EjEHZPfF+QWviVFfYV+4IV8mAZCUrOV5WIeZC/7RitBAP6PW3aTKL6HmIbLoMS
         MOU1irrGmUyEpb84tzPdZwHr+0uze9wDvWRfLivxt5Qo0Rzv62/hluC8pxQCZWm3bjTe
         LVl51CLLeaxsPYwhTUjboq+sPWH6XT/0GIDxk4QrgMdBKgDHXeyMGT/6mVWjALH+CXWl
         nbxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797330327; x=1797935127;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pOzDbFF9egsvNHWG2V+Uqz6fpXAgkk6W8aH8Uh1tDH8=;
        b=L5u+O3pB7a05sbbfBLxThQhZL0y41IxjdbCbOWxudoiehcmiqrBTNtAT2kLaeDllwW
         rIcpOXG5njf56c7THeO4QzOVjM8F4AxHVxXU4hT96XC2gkhqAN/WTvMx1BMn0uR2ETQl
         L/nppmPyk2HS5lhfPEc6oY7q8Ei7dct21guDkeYMPxqCTb3xOrFFdB1o2CJsEdZGp1UU
         c5KrWV9PhV+LmbjYGL53StRvjdqUJe8rlazL2zcQPgK8B8ni3KLxGSQ7Iv7DFB+FpRWg
         tcLLifveAJvslerjiI/OttOYdb1Myalce3O3SHQDo5fskRiW8Wssgyc+VxkH/YHWlZVQ
         o93g==
X-Forwarded-Encrypted: i=1; AL+hErGBZkglUFT1pG1UOnEaV3tipiM4WCgW6UirJ+4J7NbvVQGXEanuiwwP4oXo+EDP5oXGiTtkxe3KYaF1++s=@vger.kernel.org
X-Gm-Message-State: AB4q+uHjRJg4DArNY3Bcrc3lqSfZ1wA9EPzVUVmTYO6Q2DT3X8KjHiF0
	rJHEx4Y0gmMGbjScG2ilB0gRnV5j2Qk3eKNhEnEEAmuNXqXCSK9VzH17HE9b4inFnnBPcFJvIMx
	iP/JC1Cz3mXs/6JEgBxM5TgKlK6qwGUeWJx+IP06vbK5SAicRGXtolvTXg5X5uN+xdhw=
X-Gm-Gg: AZFdTZf9d3p3SFUGdXf6PDeaGsfrhKTPT14jBx9/Gk61vVwhV4bkhlIXFnDVxAT828g
	jMMkTJoKaIEzoL0ORmHpaJ/gsQmXV2p1pBP/lQlJ3O5JfzCWv/ipUCIOSI7E/CJY8K4LTlulPHN
	71U+w3ORCRrwsEhCEjKYI4/Ucb+YjiTZhC82AX5bb1DZIjefIjRyz1oxZVP8XU8wH271ZKaMC4L
	BXTbzBBweZtNWdrcSsibQY3D7ZzTgZcc/Tjrd/hlNosYwNc9CrG7wmmNNvv+45qYRIkQ4sjaZ4m
	gvyEmsjFNtTbUIivKowuVrW2Tl0qTt0gJujpVdMZGZF4zFbOtm94X115a4YzRJYmWx3EYUlFM0E
	N6rQezP5gg5odW8rkLGqb/5Vw4atREfjrSYRYZW0SRf07i/+J8z9V2GbPmP2+0CC3HbK8N7rG/Y
	LUZ3a/Zh1VYYcdBkgDYBCe0E9/oaFekvFSjp0ScuwRvxi4HNnmN7ZZ7x1+1zRb9VSlJPYMgk5JC
	QHxu/7CHqz+EtLtanq1ULBOh1vuq6HrERByPRI=
X-Received: by 2002:a05:622a:1b92:b0:560:2ab8:6cd8 with SMTP id d75a77b69052e-5603005572amr28344721cf.31.1797330326743;
        Tue, 15 Dec 2026 02:25:26 -0800 (PST)
X-Received: by 2002:a05:622a:1b92:b0:560:2ab8:6cd8 with SMTP id d75a77b69052e-5603005572amr28344411cf.31.1797330326182;
        Tue, 15 Dec 2026 02:25:26 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:1de7:174e:8f08:d5c7])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c803625fc5sm558981a12.3.2026.12.15.02.25.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:25:24 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:25:06 +0100
Subject: [PATCH v5 15/15] media: qcom: camss: vfe-1080: Report the address
 of the current frame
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
Message-Id: <20261215-camss-hw-ts-v5-15-122f2ea5108f@oss.qualcomm.com>
References: <20261215-camss-hw-ts-v5-0-122f2ea5108f@oss.qualcomm.com>
In-Reply-To: <20261215-camss-hw-ts-v5-0-122f2ea5108f@oss.qualcomm.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Vijay Kumar Tumati <vijay.tumati@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MSBTYWx0ZWRfX3ShmeZqD8YG1
 bi55BLvUQtD9GburLipZO0YZb21FPE9VkOHfXPnscVfoNqSM/8iJxhE00XO8803YpFeite4xeeL
 uTAnOgTrvfpoQjUsxIbaTiGHdEVlA4M=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b211597 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=uexMIrN4u8wg6xRLgp0A:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: ngiMFNxB88q5u8o54gAQW84EBiKwEQqk
X-Proofpoint-GUID: ngiMFNxB88q5u8o54gAQW84EBiKwEQqk
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MSBTYWx0ZWRfX8RqQMg6IZQvF
 7i1Px1JyI1ks6hCSdGhJGeicKnlpC/UNxL5bbQijtnLnlCDdckeEq4vsLBjXPeVPR+axGcWSwg5
 nyyk4GRvY/mC45N5p3rapzW5f/QkLS6GmxJgqKljtzmOYBMJCa74MM9SKyRT5DpA13BJndW0WB3
 T0ZqQBoezorkauXGdshz1TUzRyrC81vCxCE04zieq9OTGvVv0tRq0G4z/jI2EN4NzLJ5GYHbl5y
 TDJaS7qeCTjbjx5rFXLSAoaKqxjRoCaaRpRDVNxw1x5KQGot3WsTRDP3XSH/jHOginmIcbkeyQK
 HWM9f/rxh7BvY5l2nf6DT4FYoCOrzOgf2np7gvA3ze64HCg3HNUKDtSTBVht61GOJagzwqhWy6m
 QpinS5CdUDxYhT0G6XbGURdkqwQCg1YsRlzp+ujB3r497+ER6KAiLOc3pVgnr5VN82rJIqM2tzE
 AGInEEhr9/dM44wBXTA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150041

IFE write clients report the start address of the frame they are filling
in their address status block. Implement the operation reading it.

The bus holds addresses in 256 byte units on this generation, as the
VFE_BUS_WM_IMAGE_ADDR programming already shows, so shift the value back
before handing it out.

Not tested on hardware, no Kaanapali board available to me.

Suggested-by: Vijay Kumar Tumati <vijay.tumati@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/media/platform/qcom/camss/camss-vfe-1080.c | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/drivers/media/platform/qcom/camss/camss-vfe-1080.c b/drivers/media/platform/qcom/camss/camss-vfe-1080.c
index 68798f13fbea892d1e37f396a57c7b7f5f8d22a2..4460af03d3b55f4f035eafae1a9091087d61caa2 100644
--- a/drivers/media/platform/qcom/camss/camss-vfe-1080.c
+++ b/drivers/media/platform/qcom/camss/camss-vfe-1080.c
@@ -43,6 +43,10 @@
 #define VFE_BUS_WM_MMU_PREFETCH_CFG(n)		(BUS_REG_BASE + 0x560 + (n) * 0x100)
 #define VFE_BUS_WM_MMU_PREFETCH_MAX_OFFSET(n)	(BUS_REG_BASE + 0x564 + (n) * 0x100)
 
+#define VFE_BUS_WM_ADDR_STATUS(n, k)		(BUS_REG_BASE + 0x590 + (k) * 4 + \
+						 (n) * 0x100)
+#define		ADDR_STATUS_CURR_FRAME			3
+
 /*
  * IFE write master client IDs
  *
@@ -127,6 +131,19 @@ static void vfe_wm_stop(struct vfe_device *vfe, u8 wm)
 	writel(0, vfe->base + VFE_BUS_WM_CFG(wm));
 }
 
+/* The address the write master reports for the frame it is filling */
+static u32 vfe_wm_curr_addr(struct vfe_device *vfe, u8 rdi)
+{
+	u8 wm = RDI_WM(rdi);
+	u32 addr;
+
+	addr = readl_relaxed(vfe->base +
+			     VFE_BUS_WM_ADDR_STATUS(wm, ADDR_STATUS_CURR_FRAME));
+
+	/* The bus holds addresses shifted, like VFE_BUS_WM_IMAGE_ADDR */
+	return addr << 8;
+}
+
 static void vfe_wm_update(struct vfe_device *vfe, u8 wm, u32 addr,
 			  struct vfe_line *line)
 {
@@ -209,5 +226,6 @@ const struct vfe_hw_ops vfe_ops_1080 = {
 	.vfe_wm_start = vfe_wm_start,
 	.vfe_wm_stop = vfe_wm_stop,
 	.vfe_buf_done = vfe_buf_done,
+	.vfe_wm_curr_addr = vfe_wm_curr_addr,
 	.vfe_wm_update = vfe_wm_update,
 };

-- 
2.34.1

