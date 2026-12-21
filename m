Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797866472;
	b=yEl0fmpdo+UYNNeBjXJtFeuGWSOQBjDDiEoR1Dedd+wKU6LleRlmifKAcyvrPv8/+dYo
	 k7ZmzAQPhnESAU7gignjMpzSLUn6g2tlhZuEIUXAzEH8roWI0tbXk6a0Y3sNypHqRR3h5
	 qvJyEYaSivW64c0OxTD3llhpALBbxxBhaIt8PGjV8E300nhjDu32moykXSwjS9YLtqgKZ
	 6RrxxFbE8/qp97O2ZjAfZppos4d1f8gqZY32O4DmnwW5z7pyC8R/vPbrvhhPKexqT6ZhC
	 xRzM9u058VfrxOua+ivmWdTDJgJNTItT5UVsd7xKL1XFvaHgc5zVtqvXP6aHXvA1NfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797866472;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=4MI7dFeUamZ/zIZseC7FA1jmIYo8+6NdoaxHc0R047E=;
	b=NGRGPah104RMCES3PBIqyANQUnEq3XSzB5f7tS9dEFgsqj0qKQb8yi6k8QCvUCRS2BQE
	 HGDq0Be03h3GpdIIqigfMRcCG+JJQeBUbHr6/cuj5wZkqv4/IMliIkUUkuNy26CE8XEZu
	 tLcsvzVnZsgSewrKJrTK80VukldmY3Ln3Pyn5KyGvbPF/7qS32QgNJKnxDsQoRBV+Zdoj
	 j2uUREP588VTSjCtH19RYm5uB5Dh3jL64PGOu3NikBK2lFkC7V7et0CRx8OZryR02KvcW
	 uPmtOdW/FcmTywRYYXYq47uNpm84jtlWu3hLV87HYD90eLyEMbG6kZUUsLxXnbk67RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XXFLTKhY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QHPLXvIm;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0F4A606A33F
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 15:21:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0F4A606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XXFLTKhY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QHPLXvIm
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBVAUm1036799
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 15:21:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4MI7dFeUamZ/zIZseC7FA1jmIYo8+6NdoaxHc0R047E=; b=XXFLTKhYoY6UjME0
	2TG7AmEoJNsjexbMFlj+gCdnoo4CKTIfAuXxidAtX97QEsdDW+eeXJq1tZJdnC9g
	gfg58QK1oax20s9y4j20NTvLWS3MVtUwrBc6MPlRL8DUM98dA2VpDfwFFmQljgTQ
	0qL9ATBLnqEvcbUpVfJKcRYQpnRQcGphhCYNGpBrI3h9S4tc+nVhNONfono/WN+i
	+ktoYMuCDPfRaW/FgeHJANMqzdo8R2/ErJlOURIXey/QQw8OaAnrxNRUEb8lfvaI
	vGuvuKPbXml5RxPcTPdSky8kJuQc0VuzborjSabn3bAdMtE6yi23Tm4MhqVrr+H1
	JCAIgA==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3rhpmw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 15:21:11 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f55dc6138cso1981375ad.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:21:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797866470; x=1798471270; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4MI7dFeUamZ/zIZseC7FA1jmIYo8+6NdoaxHc0R047E=;
        b=QHPLXvImmjj4IytrNzjomp/UGe+lbV2RO27Tcl6d62gtz9VamY/t67d4DxxtmVvDG5
         0RhAJ9F4sKXo6xquNg7fZltClGRpsPnP+iMRQH2lVVCKzfkPlTb/El5bvg1iXcGdpk3y
         bwfFOsxPuUbHo5+Ec2aGN+JWbmjthQ2S9RuDVpJAqnP5mP8yQ+l60mxT74bFrtfibk/N
         eY3IYE4wfbnypIWuXAnGgkoLXuLioZTYVD/QvULklEa2M/P8JRnmeY/lnl+E/3xs6fhE
         8ANlA7vYrWLbvWbHo1+PMDJwwqAK+/Ov8jIC/NaojW8/srVwrM3aezlBoMB66QDNunxC
         ysDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797866470; x=1798471270;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4MI7dFeUamZ/zIZseC7FA1jmIYo8+6NdoaxHc0R047E=;
        b=XNc7CVC/EAQAm0UWYM1LsyFrjOu/dc6yDc9Txf2LCBIenkSH5pXVJHBUn3iofZ3sRF
         GjWHDSWKA/Z1EvVLtHDWQ2P1VjKNpP05TBp9sKxfmBZCxjxjN3MkYABcndKoAzZGHkE0
         kJzpFb5obkhMjZe/LhFhDqNXGBY5Qh408DYDL3Fz5oscfkm4RI06hwc7fTIImgMNeH//
         1qoyNQZ0G78tg+8fh+uPmI08Aw5YYIKXk0RwoGQHzYfPMNH+o1/IELaaDzvsN713hlC+
         tRbNAV/UWF8cW7A0xzJL4Twb4Lw/pOegzxRKHQt/68888U9c6bpV/8NrbjFLwO664uuB
         Tj5A==
X-Forwarded-Encrypted: i=1; AL+hErF9r3fjWh8K6jdrQ0l5f4hlqwKPk81cei4T0kH+oRKlCfdy7A7ycHHtDkThZX7NeUyc3qMgbn4IRsDE92Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uEEvM1+PodyjJAHYqtUQMImFUKSlPC0UewCB2VIG4nGP8VZw4LD
	mDYeri2prHBKeIS+n6k3AEHssz1rlG+Wt+30B6HhIs5DT0L2vpECNwPDT6IF0QHypSi0i3WPCNZ
	oOhbdCcbZMkmr0LW6MnGt2seMcc04ml+ZeA1iByM60RZorDX7MSuuYCtWXyhcdGsBMdQ=
X-Gm-Gg: AZFdTZcHcnrJHWdvgtyEL7JuC0devNEsP+ck1RY362buQ/s5uRnzqof5IRgAZqkMJ83
	Dvzt5DpDdauTK4RBRxfnPjnNiPjT8Uo3ATw9cHabKBQfhui3CmVP32qJZIOvXTpYNyPsD2p5tL/
	dUg3bcfayGJx8cKgDNwPEYSfkPJaIf2t6mW5Isfbqy6MxaBBcQJHQ2uMVPkGF/shehWqI4VXDV2
	/IXxfaKtN54BDHc6ZvQj4ub/e5WI0xTN4FttBrGJxZotK3VnlO1ayyV3U/7MhKdZi5HE8bJU6Sz
	1TDhTh82tajGWwFEkZcTf5l8eo/I2aipRvsEa+uhHqlicmH29JlYIiUK8DOhls7K0TPdWC7gtKA
	PRt2+ItewV8RKgHAVmPgw+9Xij9vqBFP7NuTauxembPf3MKcew9VcOvXhsfqYNy5LwTUNVdNy2A
	/Rzw==
X-Received: by 2002:a17:903:8c4:b0:2f4:9110:a41f with SMTP id d9443c01a7336-2f7654c6befmr1926835ad.10.1797866470502;
        Mon, 21 Dec 2026 07:21:10 -0800 (PST)
X-Received: by 2002:a17:903:8c4:b0:2f4:9110:a41f with SMTP id d9443c01a7336-2f7654c6befmr1926475ad.10.1797866469844;
        Mon, 21 Dec 2026 07:21:09 -0800 (PST)
Received: from hu-kuldsing-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7323c9782sm22230175ad.57.2026.12.21.07.21.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:21:09 -0800 (PST)
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 20:50:37 +0530
Subject: [PATCH v6 3/3] MAINTAINERS: Add Qualcomm TPM driver entry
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
Message-Id: <20261221-tpm_qcom_driver-v6-3-56e85a9ce48c@oss.qualcomm.com>
References: <20261221-tpm_qcom_driver-v6-0-56e85a9ce48c@oss.qualcomm.com>
In-Reply-To: <20261221-tpm_qcom_driver-v6-0-56e85a9ce48c@oss.qualcomm.com>
To: Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>,
        Jens Wiklander <jenswi@kernel.org>, Sumit Garg <sumit.garg@kernel.org>,
        Peter Huewe <peterhuewe@gmx.de>, Jarkko Sakkinen <jarkko@kernel.org>,
        Jason Gunthorpe <jgg@ziepe.ca>
Cc: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, op-tee@lists.trustedfirmware.org,
        linux-kernel@vger.kernel.org, linux-integrity@vger.kernel.org
X-Mailer: b4 0.15.2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzNyBTYWx0ZWRfXxx/P5cBsed+X
 lOBFIb8KBYmomhGp2QSoilBIbJdUEwmoCObZvnCfUAyOhxyC5gU002suBM8zO8miC4yxZLRXqQs
 7cEk1Ps1q60b0UcnjhB/avPAuF/jg0LzHmmH3NT+gFQg+ZvukZ4ktiXhe0TzQbYsAc7Ag1fYqSZ
 A6xAlhfjaf+ZhVH0UpmQuy8Lt6a8VBnTJ3SM9tjAUrQyv3KDlSNKIEXNlv69QWMcP/DaFJLaJnE
 YNYdFaDFVpBRBtxR7Lzc9vYtTRDAAwQY0Ua4cwUqi9w+aEX7aneOju1YV8FG7alQXzr5hlYcD33
 0QChwg11MWWF8KNYerwIfTRKuTlIU4vsABXhW9AD+P7Z6pCmWu3eWmgypYcEw5lT9TUqt+uUwc/
 /alM85Q4IEiY2esb1G7j+at5Hx0xBYdomDwuhLHkt8VtYRKWrDzFxgaMH8076ta41IKkRR2OO6/
 /DOqwY55WKmYEk4O/hg==
X-Proofpoint-GUID: YkrmwETppayb3Z_v_LDV7A9std2Fy44p
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzNyBTYWx0ZWRfX7skxM/3YaigV
 GtPJXrXPfZqt4CgDzX0LfQVm/AIvTck12Seelrjh+J6l2w4Ucpmr0gmS/4OHp1YJ5NHd483+50P
 N7SXKnFF69rm/iJCKAt8NHVVi3PvOTY=
X-Authority-Analysis: v=2.4 cv=GYSCDgXL c=1 sm=1 tr=0 ts=6b2943e7 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=tHMf5gnvwFDjO4kcr9MA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-ORIG-GUID: YkrmwETppayb3Z_v_LDV7A9std2Fy44p
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 adultscore=0 suspectscore=0 phishscore=0
 malwarescore=0 impostorscore=0 priorityscore=1501 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210037

Add a dedicated MAINTAINERS entry for the Qualcomm TPM driver, which
uses the Qualcomm TEE interface (qcomtee) to communicate with a TPM
Trusted Application running in TrustZone.

Reviewed-by: Jarkko Sakkinen <jarkko@kernel.org>
Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
---
 MAINTAINERS | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 37bd0dbd65d5..91651256ddb0 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -23722,6 +23722,12 @@ S:	Maintained
 F:	Documentation/tee/qtee.rst
 F:	drivers/tee/qcomtee/
 
+QUALCOMM TPM DRIVER
+M:	Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
+L:	linux-arm-msm@vger.kernel.org
+S:	Maintained
+F:	drivers/char/tpm/tpm_qcom.c
+
 QUALCOMM TRUST ZONE MEMORY ALLOCATOR
 M:	Bartosz Golaszewski <brgl@kernel.org>
 L:	linux-arm-msm@vger.kernel.org

-- 
2.34.1

