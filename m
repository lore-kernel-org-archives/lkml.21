Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797462953;
	b=OtbkgHtQ87Fgmecjo+8EHJYnp1rzVjt8tClsXeCrPprIOASxEW8EvG1KDZ2pxPQzVxgN
	 IzteJaBkxfkKJXo+3lbyy+Q51JGWdDl+2F3ei10oneeE/6b6PI6yr+cbvuEvd74h/GGI3
	 oH8Cbvjag/O37xK7zY1bQr5rORUz8HNnt4eIfrdYC03VOU/O+zeob/M3Q6Y9UsVBMqbbd
	 WzuncAyWVTAF8zsmV6Mf0M+1PIj3nqpmxDqpyqpoaF8JVq8yqZbkuUrQj0ESbdYtQnMtD
	 ZIROyztsNujMCvEXuZv/Me0MGH0GSeCkyXxeY0+3gz2Xr6giZRvlNze5FqJsYf+CC0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797462953;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=2q/y2qIHnYxQdTLTClLCL4xXy1juNqdmINwFO1xKgw4=;
	b=NTOnyCRskX5jl/qBuLcicqg8LoKA7IDFMfXeZzYgfEqHrFj6oMPjM2r3QoS+fBY8QmLs
	 bdbo3iqo8JKUHbD4RmbDQiE+vrA7qqKPnvvyzK74a5iCBikHhFGAc/eo0RWftFZniel9H
	 /JB/+M3TOpdIqsJEIOOYN3Zj0Z4lkAhpP3MhJgj6QWInL1NPuA+9ELFxnXkVBKZDegUl0
	 eQMaSFMr7c3iyMZrDW1W/KMz0jwIQcWMdjEzfIyDSri7YRezwl/uuYw+jtnyBlRPsvQsF
	 /J2NwgyC512RhACFoJ71JLdBPn3RXzzArWEpDTtklaAKzJjZNbJ2WaO6FtXGhJXRCLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=esfwj9EQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QIgaJXvd;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75D8760A2639
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 23:15:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75D8760A2639
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=esfwj9EQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QIgaJXvd
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6ZmC854757
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 23:15:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2q/y2qIHnYxQdTLTClLCL4xXy1juNqdmINwFO1xKgw4=; b=esfwj9EQPEKC/gaS
	hJBQXFW5cm8IMkagNeWOodUhTLHFIQf5wZUih8KRSLEgG7+g+VlAk44pJrupBqv0
	ekvAgpHjKPov91GlZfNf0cksxInmXepHg2o4T6CM3o/q9lzLwpPmp/Vs3MqJA6BL
	h2JEOb598SmlEAAxDep/YToBsdY0xeOK4Goh4cCJnVWsjPsvbJhxiJ8xFxGsto0f
	QimSuIuZIg4dmRiOq5sgPz6fqTQIAT5z7ND6ncltlrm8JmUVeIisjSi933naA6ty
	8Uw8gaxvNRe4UzClMn0Z+Xm59ju+JAA3NMoEQZmHc1oiZ/wPiJCzTpizPegUakxh
	wBKxWg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxqxhe6c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 23:15:50 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f2005ce21so32285685a.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:15:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797462950; x=1798067750; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2q/y2qIHnYxQdTLTClLCL4xXy1juNqdmINwFO1xKgw4=;
        b=QIgaJXvdjMM5EEDCHtNlTpOI3NxKWWD+1A7ckJFC7SwCM18nsFx5/pahdK6W5ulNyl
         BoGjhnhDM5j/KW8Qn9+cUIB+l53j0P86Myiu327kX2Iv47KKtn6eCadTpgU0wEaNI0bx
         EcTMyPYx47MyxVd14uE3IgtZ2+khC9YIacA5I+U6d8reESlnuqE2C6EVfMTMCh9xtKha
         OszRY41K88TpvM6wFSN9TeKEg7tyv8INomAEjgMFVyJPf8/qtaMUHDY+mMIGNMPPpybT
         dIEA+ifWw3qtaxO89VrNttF5KDVQHI6Q+li0jfxabaDTTXZ4gUoOVatjCQgSugdW5gSL
         bTZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797462950; x=1798067750;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2q/y2qIHnYxQdTLTClLCL4xXy1juNqdmINwFO1xKgw4=;
        b=XeY0SVH2hqyrISC8mqHOLsbx1FPwhuSj8pKFhvAAYL/KRc9yR97y/X9zTNS/coHt4v
         hQl4Q6ARv2092C9hzvdgMtqY8SZW6Cd1G0UmhRY7Wt65Nf+fA3Z7kfZbK1mMV9RReNOI
         r2zIwy6X4zD74cPNg7KG/OndWfnlWqHjsg3NJhmRoqXPDl8MMpuK0I7LpQSwOnFGGvsD
         DvuV4B2Aw9WXvlHUTLYioSV+qvlstTOTQESbFjlQ6+4Aa9gD1LvO+c4aFB+2bR7++Jg5
         lizGj2Y0vggdmn+cgrUn5YfGHgroNN3ui/FNxSLjCOOZk2RROTBnt37k0fwN/Lghw2GE
         hctg==
X-Forwarded-Encrypted: i=1; AL+hErEcSU989RJ5lEOUWB1z4iFaB6glCmvUfJDdP+jrxHFBSZabIUMnkHpydDm5BpSYFhgkTCKLUEFpL06mHw4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEhPAj0SEJn3HxL5CaCYST3KYfTl3KQoSGZl1q4LF22krnLP73A
	gSiYzDij8dzpczxGSYkoMBujGzjnduiDaiNHNaHnRVCCUqRa+IrFLB1RnQrWhsvPsWU/j+Lcl1x
	lw4VCyfkQobqPphCw83Ije1n7tcplo2QBAaJ4ZnJYm9n+VPFUuShV4cadM3IM0UUykYWeFapnSB
	E=
X-Gm-Gg: AZFdTZfqG+S5LSRl1X4w25TKZVR2c/j5yG/98rhEdueIkbWX88QIJh2pcFESUD1Hps5
	hu5GbKxAUtZvRBzlhApq3luOhheZxHg2FDmEdraKd05QItoW34/mtezv2zAwIRCdzIU6wuMC+Mj
	zqtU44/LjhpRvjpoUxY790Nz9oQzjZuIsNmw3eJ+ICFtMj6KaoRZo10wUeQyla5optOmEvmnqXW
	WuLKNJY/sbKsGNkuWJvfmT6ZA6VsYoCgvROARJiPQOzxjKI5WiVKUxtOr51N4eC4adzP1C+f6PE
	DXsadstN+S7xNDC+1gLNWQnUyYy1vIZD6xq6BaYc51TB+efL+OUmMyVwlg2xIXiQQHZo6n5kQkP
	QJp/1Gyv1CXkIU07QsbectGhVx0mTPhoO1mlBlZRao4Dy8yNsbC3ChBdZ1jhrY3ISqB44UU581Z
	35DjRocEFV1Xg98SakvhOWlJMP0RDKOPOK6XohVuuF48h931VosEohw9e+7C4PNNCXOizRWMgF
X-Received: by 2002:a05:620a:5413:20b0:949:710e:2cdb with SMTP id af79cd13be357-94d4991e679mr596638485a.69.1797462949646;
        Wed, 16 Dec 2026 15:15:49 -0800 (PST)
X-Received: by 2002:a05:620a:5413:20b0:949:710e:2cdb with SMTP id af79cd13be357-94d4991e679mr596632885a.69.1797462949003;
        Wed, 16 Dec 2026 15:15:49 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043b238sm1439337e87.70.2026.12.16.15.15.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:15:47 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 01:14:52 +0200
Subject: [PATCH 21/27] media: iris: return dropped Gen1 capture buffers to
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
Message-Id: <20261217-iris-gen1-fixes-v1-21-8ee658176c5f@oss.qualcomm.com>
References: <20261217-iris-gen1-fixes-v1-0-8ee658176c5f@oss.qualcomm.com>
In-Reply-To: <20261217-iris-gen1-fixes-v1-0-8ee658176c5f@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hungyu Lin <dennylin0707@gmail.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1833;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=psJr2D0a87nuNMwnMTTNkoRsPoCA7tIgJSjd9NhfgiQ=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIxtxN+bcn2CgBN82tzxE35euKH66OazdDoPJR
 tS6sMy/BTGJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayMbcQAKCRCLPIo+Aiko
 1cJSB/49piGrJgawusMefJ5KKxV6JsLaoFe6uEXjG+l06wzOR2wbM+lPY897EMshdG7wVbJLPw6
 K/XNnHx2KK6RlFrTnFg/WxKcenOcZ/KZIvqWMaPlUjzUY0fUhtX71aJzkz+dvyna4f7pCmlgbrW
 sVU4honYJHMHXK1D2EJa3JbjZpySpsL1vS/lFkizFrqqTge78z/TUC7ZS8HtGEa8rydxBl5Sz6H
 QclVgv/UX6PFpUmHyBi37/6IW/VCQQ2eoF//UaTuU7k7kXOVZZQtOFesLq7/SweAsgriyaXTu8+
 gZSpSsp4xjWWD97uM34r/0U44O0064FsqrmBZLCRcWh7Y/b8
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: d6QVIfLJemCom27c1eOaUvyB6F-p9VMv
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX7clZblaJthMJ
 1vj/Zk1yjYqq+Mi7vTwHgbxzOTOabqT2AMkwNsjCwz9YIhbckLhU+jaUxSYxMMl0hz1C83icri6
 dJEJvo2ojaxvHC79WkJrAPehNTroZco=
X-Authority-Analysis: v=2.4 cv=dIszC+Zb c=1 sm=1 tr=0 ts=6b231ba6 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=5hx6T0r98MmSCcsAJV8A:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX6ygpQO12WNQf
 xQ4DHKEUk9PAACWnx3ZiwjXHh5PaLQvki5CTkKRr6t1ic8eYflv8sob/CbA2HdHKrhLN8o++XuS
 0h9kLsJ4fOvjzP2jSw1V02aq6KglNgy6EosgXgRTP4XWc29q+37TMx6Mzu5igNq/rNQGRq9SZy5
 2wI2k2rnBhrABB8AzLfBTDX7DjJ7skpnFOo1mZbsCwQh7RV/vqpssUYoS3EpRA7osYxWzjROYES
 D58sfEHh/o4YXo2ALlHyjitX2PXn+pbjV01m42aQIe3h0Yt421k5EYyDsIlgEfuEoYr4KtZWPHm
 AzlRPTqeoPE/XkithKzRKvaqy6aMjWGPZSvEYuoxw85qbtFgjK4b+sL229rD6yMUOzh3gMw0K0b
 L8fiulDb4NfTitmZgO7ygcebzy1qtx8CUH9jKZP3bJ1IHeLgjpUwL/kOg9D5E+NnS2z8t09Kxsx
 jupQ8KB6STwdqpf8Tsw==
X-Proofpoint-ORIG-GUID: d6QVIfLJemCom27c1eOaUvyB6F-p9VMv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160092

Gen1 firmware hands back each picture it decodes but does not display,
such as VP9 hidden frames and HEVC pictures with pic_output_flag unset,
in a capture buffer flagged HFI_BUFFERFLAG_DROP_FRAME. The driver
completes it with V4L2_BUF_FLAG_ERROR and no payload. GStreamer drops
these buffers, but FFmpeg outputs each one as a frame, which fails 17
VP9 conformance vectors, among them the superframe, show-existing-frame
and intra-only tests, and HEVC OPFLAG_B and OPFLAG_C.

As done for Gen2, queue these buffers straight back to the firmware
while decoding. Buffers returned during a flush, a resolution change or
a drain still go to the client.

Fixes: b791dcfcba3a ("media: iris: Add handling for corrupt and drop frames")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
index f3a1efeb29d4..c8b6e198a386 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
@@ -490,6 +490,16 @@ static void iris_hfi_gen1_session_ftb_done(struct iris_inst *inst, void *packet)
 		return;
 	}
 
+	if (inst->domain == DECODER && buf->type == BUF_OUTPUT &&
+	    (hfi_flags & HFI_BUFFERFLAG_DROP_FRAME) &&
+	    !(hfi_flags & HFI_BUFFERFLAG_EOS) && inst->state == IRIS_INST_STREAMING &&
+	    !inst->flush_responses_pending && !iris_drc_pending(inst) &&
+	    !iris_drain_pending(inst)) {
+		if (iris_queue_buffer(inst, buf))
+			goto error;
+		return;
+	}
+
 	buf->data_offset = offset;
 	buf->data_size = filled_len;
 

-- 
2.47.3

