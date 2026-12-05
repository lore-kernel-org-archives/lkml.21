Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796512358;
	b=TXN4j9qpzA1aLnArLJ3Q+N4P4TXjaGgUM5JOVTdkheRuuaem7gCLCah3OKAVvm0wQspA
	 aG4iOMVXqt5H1pPPkmryhOOYxwNRAHl6jL/Om5QkNrBv0hzKr1VP26tl4/r92xKztoYRk
	 OGCXtcveXqh5zB0ZcdK9n+tO9PxDWoDOqkEzkY6BRRW4g273kw96hJ+NARk2YecOUaB3F
	 E8aFlU7eBCotCdQ17t3HOihOH9qroviC1UyqPUFj5phkXVY61E6ruNBtS3C+xV0ydbebZ
	 UOxnDu6BqlwPxkOnP3H1u2C0b6Xv42SZm69HXW1o6alDUCIrTzxSnmXIY/gVx0HSQiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796512358;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=H000/jwmlhtocmhowFUjZs6Bs47mBCnGXAx4yGIy2V0=;
	b=iTrYzPYQZAFuwKwNL4hv4kP0naqF5QqZKwuaZVGWOzMpmCXKORLVqXiDGf24jch+QFl2
	 seL5OZc70RAVCPPmSE2qzhojUUgAHWzSNA7FLSKxZbJvJBoE0JOuNmMxsgwpBoMmFfYek
	 KwfU+EbXIEJSNa1JAaTVJvmkGher6eQ4VwsEQVwrA5phnNhDLrNLXkbXXa36nGC1CRXNw
	 SK3iMAeO04I6hBTqkYV79vL4f0NyuHbOu9T+hhD937aVGZYlQ+A1tdx1CJtOVeuyKiUeI
	 j4DOFfigoWMH1rtSQODIOSA4vAqgISlCtbOUzXwD6X3Z6PhYA9bj0eefD2wWUZ+aqhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Mjh/qAQ3";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E0cjbLSf;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E59D606A680
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 23:12:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E59D606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Mjh/qAQ3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E0cjbLSf
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B5K5uFo3616956
	for <linux-kernel@vger.kernel.org>; Sat, 5 Dec 2026 23:12:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	H000/jwmlhtocmhowFUjZs6Bs47mBCnGXAx4yGIy2V0=; b=Mjh/qAQ3Am5lusx1
	wIlW3eUJIj81jkZ8+GvCzMvbZvlgkoJoiVCJsYW8ROWXDMrtwt0F+p8qrERSgGsy
	Q4WUjP1CzbDhl0h0Me45t77/DEH1u8f1tbYt680of1sBYy9eQc0L968mHj+T7g00
	srvbCioevRX7nr45Sh0rl0zJOkaKWHswn9OtQZDNtodhJ8o7nJWcgPscXadf+taz
	GzzsAuyZFM6q/3muYoMDcWdXKW33wXOddXb48cBRHXZI3ChB2f6hGGiMgGPG9rwo
	YQKfa7FfZ/VAcgGKnjAwFbAH1Nt2dyy9P2wBu37YqrGImInNa6jGTx6LvQTutGoR
	No31RA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjh2b2f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 23:12:37 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94a92c98adcso134743385a.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 15:12:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796512357; x=1797117157; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H000/jwmlhtocmhowFUjZs6Bs47mBCnGXAx4yGIy2V0=;
        b=E0cjbLSfCrCkWKp7+8k69DCptlAfLY0MblExsVD3o6If6spmvkFvadijlDczyvd0u/
         BlDa/D3ULD5noawn/ajO0re+CsEOxbE7C6oXOBTvAm5a7ADNHfA/sUuileYfnbDyM3w5
         h7Ckvl/yMNTZt5R35ZQ/AlR6lkx/ikL4rWXfNt9LGOuO1p6kXEYGctCjMS4BsDiKIgkj
         Gdv/dKbjxyGWxNHSXRswgoX1QxMwqChUh8ySqKzpq7fFQAgBFoqZNmNZDuUcqJVVds3p
         5xxk9hU33XKSKec54VLa7y0KjJL0eWrFvMHINHGNMXdK+hDrk5aLitr5DqAExywsCcSD
         E2Fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796512357; x=1797117157;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H000/jwmlhtocmhowFUjZs6Bs47mBCnGXAx4yGIy2V0=;
        b=syfFYnr5hEpDBJvfE53BkjrOuIpSy9ip+rovgxQuEIN5xP6idW55Xw3tEXUGHMSB3m
         HS/t/3VublB4jg7iGIIzJwD5tRnyjboKWQeG/UAdZtUyITnHwJvsvc/AfibFGzWSHEpK
         PahmZI0F4x8iPzrpuZOtD4ZhykJWX8zByoTfyXctwh9BRhNSm0WkmrynfttQ30PSbmQp
         otlp75nqWreGcUDTEoSaej7omdK6iPTfeHRvgWvNEzQC09PZ+KTn6LsZda4RGvUg+0Yw
         oGL2p62YffCVULZLMALNWjBk80lGbM7Il9Wr0Mg82Eczje72C1bnCO/H/x9nLk0EplY0
         ZeBA==
X-Forwarded-Encrypted: i=1; AL+hErEQq4YUJ7wO+rBam6+f16IHjGLb+fBi/cu10AuTZKb97VaHw9X3rbakNQEzxAQcO7EV5R9y2Jk0YA6owmo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/rTn9i8ZbSeNixJGObUHBWrrB9FdsVf4JRY3XrPCBmP6kPod0j
	Rz5rYDAOZ/ZU0TKfs5Noc4lr9z6LNuzD+iHwHUwbDtc0L18MzzXvLCd8CGIQ8TFUBQOsJTKAqT/
	bTe6toHufw6m0pFmQz1KDjc/8ZOWUtiUQHCD5gYRuh1Gj4Rwa9OYym829rZTR1Xt1eRQ=
X-Gm-Gg: AZFdTZdpmRmo2oSQPaLAm9y608pp/1xQTtstOdxCwTOADeTzkfnQyXbMmQz7F/bXQOf
	jmZyCbWwdcCdQGW4K8vPMebzQ+JHRnl4K0zuLbuJ8CuG3QDyTM2MtCgYbglfRxmPU13qj7iAjvS
	JjNR9w6AXZeRfFV06QgzMEZzKlrwJTHZQgMyy59MBUW8WPheTFHfstPfsFI1Uu36tTwmG3+IdBW
	o6nHvuQFGDCzxqsGcSrsDkcTmOFLDprvGldywIwmXm1jghnNVdZOiW+fTnlgYYuF4SyrpzX8RNn
	1rksa7kMMX+mF3YG+/rHcPVMsmsV3OMbHZAqKdvH3/T9FnNwHzu26qgFDkDUmyWB++IG7Jv4h6j
	2nIzwmxpHMdt4ugoNpckiUZftWsN/mtuqZyW+k1LgbJCVhYTypxPjpTk0oum5Dw8PuDpfT3dttl
	ulQ3eG72uPqxhH7rIEc0OH8FJX+0aMIdbbykFLh8N61uZHlh5A6K8R6gi8+MzFdg==
X-Received: by 2002:a05:620a:49e:b0:93c:d209:4ea1 with SMTP id af79cd13be357-94a722d2240mr1144827985a.24.1796512356539;
        Sat, 05 Dec 2026 15:12:36 -0800 (PST)
X-Received: by 2002:a05:620a:49e:b0:93c:d209:4ea1 with SMTP id af79cd13be357-94a722d2240mr1144824985a.24.1796512356077;
        Sat, 05 Dec 2026 15:12:36 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c393ac6e14sm528447e87.77.2026.12.05.15.12.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 15:12:34 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 06 Dec 2026 01:09:50 +0200
Subject: [PATCH 4/5] media: iris: size the encoder buffers for 10-bit input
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
Message-Id: <20261206-b4-iris-gen1-10bit-v1-4-a01a8b901ce1@oss.qualcomm.com>
References: <20261206-b4-iris-gen1-10bit-v1-0-a01a8b901ce1@oss.qualcomm.com>
In-Reply-To: <20261206-b4-iris-gen1-10bit-v1-0-a01a8b901ce1@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil+cisco@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4619;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=IUhlUMuumeqzQO8yNfik1My1yQP3soFxdKaQEUHljxk=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrFJpRSQrMacxGNtzdpo7I9Z8r/llfyeZ+0t8dr
 relPGlrJueJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaxSaUQAKCRCLPIo+Aiko
 1cBLB/4v+IMbi9ColcD7MqITFdyHkx+tjA+O9hlWkvgBeBbr8KqRwDzSOcSVxPAkS0Vos3/EULw
 ynSz94BavQ7vZ1PQvrxfAoP6nQpAdBGTzDZKolm+N6G0zYU8AhxJ2SEpiCY6+kZXDuFdaTm+r5E
 BPc8hLrXSj8SYGpuv0udVcJ7i6vgQ62vGl0DZ3gok2etVU8vFgPvzDzokA5rLs65ysFf9ZhOw5C
 WpGb38zZ9FIwg2ng8IBKbV+U+DckjkmqC3xR3MDXDvwRHJaI+SodcqOdU6wk9hbxhVLrgPLsDQ3
 UxUCacs0pRI6q5WVjUWv44m+WnMcedRN7RF6eZoAc0tAcqt+
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDA5MiBTYWx0ZWRfXxontm2cwNcef
 FiM40tXvmIQeNOgu5d5o/PoT6cf520E5d+LKN6olRIzGPn/WzkS+ADqUVIkVNYTP9fJ3Qz6vfP4
 4FEv3r1AfKrlP8v9lBP4GjCzxdbEwA/LcXiTSwueZhHFvROShamTUw0AmjGOpHCTlv0x82EhfLZ
 LDelytF5QW4ca5Dv51ivfvlahJHTOCtMMs5zsU9kIzozALOrgTuIGXppkR8S8AyQc13mVJAe0cK
 skqmheo/4f3YNdYSv9mKcdOp+VwUVG+lIXSOGcgGMEf1jKGelxViMSO6UegPuQ9MxZ3PkW/AuRe
 TBbvhwioJj4pWaiP14ULkzr2OCQ61CYunHWCB7Mad2CbgqtI2iFkFZ27SwTNmK3ppwL9wyVZ6Ag
 g4m20cQC6RwCCW2bpe7OGPtyNozhN07tfuX2suRo8MY9u5zG7DkthTqrNLcHKf+1oAYIEWnynwa
 wKZbGr1s+XLVE+0YysA==
X-Authority-Analysis: v=2.4 cv=NYpzRGD4 c=1 sm=1 tr=0 ts=6b149a65 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=Bw1ukwOnCJIiFQ7bcqcA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: 3k8FF1wHNc6Wzi5jfxfXa7K9Yvlx3OEj
X-Proofpoint-GUID: 3k8FF1wHNc6Wzi5jfxfXa7K9Yvlx3OEj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDA5MiBTYWx0ZWRfX/RGF2zHfkuth
 GBxJfSeRjcooZHAEOSaaiUAxWiOzLO5a1tySMInWYruMlSsPlc0klYaYEMnoTTwbzkQHz5ysQzc
 YX2/rznAsfM4MEVR2C5sDwRlRAExcmI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_06,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0
 adultscore=0 priorityscore=1501 phishscore=0 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612050092

The encoder line, scratch and VPSS buffer calculations take the bit
depth into account, but every caller passes 8-bit, so a 10-bit encode
would get buffers sized for 8-bit content.

Pass the bit depth of the input format instead.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_vpu_buffer.c | 36 +++++++++++++---------
 1 file changed, 22 insertions(+), 14 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_vpu_buffer.c b/drivers/media/platform/qcom/iris/iris_vpu_buffer.c
index 47388036d1b6..95567f403721 100644
--- a/drivers/media/platform/qcom/iris/iris_vpu_buffer.c
+++ b/drivers/media/platform/qcom/iris/iris_vpu_buffer.c
@@ -1769,6 +1769,11 @@ u32 hfi_buffer_line_enc_vpu33(u32 frame_width, u32 frame_height, bool is_ten_bit
 					 frame_width_coded);
 }
 
+static bool iris_vpu_enc_is_ten_bit(struct iris_inst *inst)
+{
+	return iris_fmt_is_10bit(inst->fmt_src->fmt.pix_mp.pixelformat);
+}
+
 static u32 iris_vpu_enc_line_size(struct iris_inst *inst)
 {
 	u32 num_vpp_pipes = inst->core->iris_platform_data->num_vpp_pipe;
@@ -1778,12 +1783,12 @@ static u32 iris_vpu_enc_line_size(struct iris_inst *inst)
 
 	if (inst->codec == V4L2_PIX_FMT_HEVC) {
 		lcu_size = 32;
-		return hfi_buffer_line_enc(width, height, 0, num_vpp_pipes,
-					   lcu_size, HFI_CODEC_ENCODE_HEVC);
+		return hfi_buffer_line_enc(width, height, iris_vpu_enc_is_ten_bit(inst),
+					   num_vpp_pipes, lcu_size, HFI_CODEC_ENCODE_HEVC);
 	}
 
-	return hfi_buffer_line_enc(width, height, 0, num_vpp_pipes,
-				   lcu_size, HFI_CODEC_ENCODE_AVC);
+	return hfi_buffer_line_enc(width, height, iris_vpu_enc_is_ten_bit(inst),
+				   num_vpp_pipes, lcu_size, HFI_CODEC_ENCODE_AVC);
 }
 
 static u32 iris_vpu33_enc_line_size(struct iris_inst *inst)
@@ -1795,12 +1800,12 @@ static u32 iris_vpu33_enc_line_size(struct iris_inst *inst)
 
 	if (inst->codec == V4L2_PIX_FMT_HEVC) {
 		lcu_size = 32;
-		return hfi_buffer_line_enc_vpu33(width, height, 0, num_vpp_pipes,
-						 lcu_size, HFI_CODEC_ENCODE_HEVC);
+		return hfi_buffer_line_enc_vpu33(width, height, iris_vpu_enc_is_ten_bit(inst),
+						 num_vpp_pipes, lcu_size, HFI_CODEC_ENCODE_HEVC);
 	}
 
-	return hfi_buffer_line_enc_vpu33(width, height, 0, num_vpp_pipes,
-					 lcu_size, HFI_CODEC_ENCODE_AVC);
+	return hfi_buffer_line_enc_vpu33(width, height, iris_vpu_enc_is_ten_bit(inst),
+					 num_vpp_pipes, lcu_size, HFI_CODEC_ENCODE_AVC);
 }
 
 static inline
@@ -2051,7 +2056,8 @@ static u32 iris_vpu_enc_scratch1_size(struct iris_inst *inst)
 	}
 
 	return hfi_buffer_scratch1_enc(frame_width, frame_height, lcu_size,
-				       num_ref, false, num_vpp_pipes, is_h265);
+				       num_ref, iris_vpu_enc_is_ten_bit(inst), num_vpp_pipes,
+				       is_h265);
 }
 
 static inline u32 ubwc_metadata_plane_stride(u32 width,
@@ -2135,7 +2141,8 @@ static u32 iris_vpu_enc_scratch2_size(struct iris_inst *inst)
 	u32 frame_width = iris_vpu_enc_get_bitstream_width(inst);
 	u32 num_ref = hfi_buffer_get_recon_count(inst);
 
-	return hfi_buffer_scratch2_enc(frame_width, frame_height, num_ref, false);
+	return hfi_buffer_scratch2_enc(frame_width, frame_height, num_ref,
+				       iris_vpu_enc_is_ten_bit(inst));
 }
 
 static u32 iris_vpu_enc_vpss_size(struct iris_inst *inst)
@@ -2145,7 +2152,7 @@ static u32 iris_vpu_enc_vpss_size(struct iris_inst *inst)
 	u32 height = f->fmt.pix_mp.height;
 	u32 width = f->fmt.pix_mp.width;
 
-	return hfi_buffer_vpss_enc(width, height, ds_enable, 0, 0);
+	return hfi_buffer_vpss_enc(width, height, ds_enable, 0, iris_vpu_enc_is_ten_bit(inst));
 }
 
 static u32 iris_vpu_ar50lt_enc_vpss_size(struct iris_inst *inst)
@@ -2155,7 +2162,8 @@ static u32 iris_vpu_ar50lt_enc_vpss_size(struct iris_inst *inst)
 	u32 height = f->fmt.pix_mp.height;
 	u32 width = f->fmt.pix_mp.width;
 
-	return hfi_buffer_vpss_enc_ar50lt(width, height, ds_enable, 0, 0);
+	return hfi_buffer_vpss_enc_ar50lt(width, height, ds_enable, 0,
+					  iris_vpu_enc_is_ten_bit(inst));
 }
 
 static inline u32 size_dpb_opb(u32 height, u32 lcu_size)
@@ -2452,8 +2460,8 @@ static u32 iris_vpu4x_enc_line_size(struct iris_inst *inst)
 	u32 height = f->fmt.pix_mp.height;
 	u32 width = f->fmt.pix_mp.width;
 
-	return hfi_vpu4x_buffer_line_enc(width, height, 0, num_vpp_pipes,
-					 lcu_size, inst->codec);
+	return hfi_vpu4x_buffer_line_enc(width, height, iris_vpu_enc_is_ten_bit(inst),
+					 num_vpp_pipes, lcu_size, inst->codec);
 }
 
 static int output_min_count(struct iris_inst *inst)

-- 
2.47.3

