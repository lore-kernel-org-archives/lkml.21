Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946156;
	b=DqwD2YGQvWBFEIFE6PKS/Synl/J+NkG/wEdiFfAta+V4sCDryz1iE+oSrNfjAYgVmDPq
	 OF4brf7LCkdIpOFwiBGvxVyWwQ6uSH2eDirLCHNu64WvjKShFUfAUwVpiZ9IrK/BCBqRr
	 kEWzllwd+ZxN7JeqfSBqkXsJDFbfCxZMHCIv+Gd6Ee8pCBohD7BQHYwTacxwGM5AJ9MJ8
	 9OXEwmqRHo538W/IhNz8X4zWHJ7KUp9IrDg5jdwcPvQsHXsFunUpl0nD9WCc3vhOl8Wfi
	 b+WebVWmoztzBwL6utv/gHUbzK1Rl3fuBvFlGPyIs8j8xhGgL6R7nBLpifKskxNVqrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946156;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9bT5TcLeHXVEtMaXAUB7EFaobWNnI0VCxGJAMj0Yqic=;
	b=2BV+L+Ou494jv9GiOXfwYZhNUdLr9Fcl/k0K5LSSF8s8B3Z9/eOhZUMIHtg7cXyYOzAP
	 ePGQ1Zlk0pN1EDSs/gSvl7ASAjOoPBzBqpzW7PiZyuDGAv5EaRR727DNK38jWCmJ7drRR
	 KQHogKH35mrqmvt+XMU6ARdw0Iz+KmJit/GGDeqQmXibH3WDDXSdaSA7emfb0/TIGfx5d
	 p5diXRKWPRlDJRXO/p0EW9uZK66NvELltNR6BdE/3yXrdACN9kSJtsbkJd7VkC7zZ85Jo
	 6XYhfjhkM5d9C4tI9cb3ZQH/uEWlzAiQUzrDfyTgSmPeGoJHnQ0brH/AYLn/noA3RKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="H1sN4f/J";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GmRbXwRX;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 325A9606A68C
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 23:42:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 325A9606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H1sN4f/J;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GmRbXwRX
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAKtCxF1528990
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 23:42:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=9bT5TcLeHXV
	EtMaXAUB7EFaobWNnI0VCxGJAMj0Yqic=; b=H1sN4f/JKVBjztjkQ6DioWDYNeY
	TlRmxZ5HN3YXz7LvLzhltbwtXY0amehzcV8EBD65PWrLJVXKFFu9Ql8QGwE3Eohx
	yBl39gnhgHmDHvBE6LvGN/lGcu/tdzsrtQ484ahigHx9APgKJ+IffDPqapPpZlcI
	f7C0vPG4fUsCFNXUD10P5T9G09U6SKXqudsr8CS9msLPYO5F3XEjdHhWAprisgDn
	++Z1BvhIbE2ZG8Nj2hbxPuD27/9eQHodI6mRMHrioxIpqR9cJWaEToMMozemozud
	vi83h/1Gg39hftxOHoH6FmRW+uqDdM0FMtSI2xIS3i0nh+FK2OyvcHna69A==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3htgg5j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 23:42:35 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f08491d837so483275ad.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:42:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796946154; x=1797550954; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9bT5TcLeHXVEtMaXAUB7EFaobWNnI0VCxGJAMj0Yqic=;
        b=GmRbXwRXj718gCiAC6TJZEgGZemyHDMdCrGN7ymTQrm+3tX2d8kmcLxtJVrbN3ySGi
         BlrhmKtrV/OuHDien7IlgMkrTk3GgMj3eEjVwW3ELytYH8MarUwA5QpUzSK+c+/xBLeG
         NHqFHKTzKk1P8nFRtxiC5guD0kzgiV8Y4E0t4Wz+jQmaTfVNXB1/hYZgEszfkElk0xBZ
         RTIbukAQ1US0NTyce3bBRRv0zJudXsiTtUWEre1rwW+F2zBiVETuldw9ZpP+cdCMkLU5
         aQEHltd3+2RVQAPGsuZPzYxAvk+gSycQ9hNy9n1+poAKtY8GH0ZT08XXSHk08Lrc2ryI
         MS7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796946154; x=1797550954;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9bT5TcLeHXVEtMaXAUB7EFaobWNnI0VCxGJAMj0Yqic=;
        b=OmoHXxUCo4/K/PzvLHTulvk3POxkKc68U/nyBv5RxyvaEiAgaTLq8KduSWsCJDCwf1
         jGb/OBs6gTCz2bQ2WlzUDd88g2poxki5WnIHZ6RsNCWZUWCYPMfhHJxxhtciLubiBKOt
         jr5Zua5bYj7NgLuL+1fk4EyxdlXbV3J9yH/RPm+e8NUeG1nHJI3vVqEoxxQWPBKnYU7A
         U/AFWCIuWJD7U/fRVgI9tzVoYiiZWtedwMhotgKjjFccnhPTn3GvkwJaR1cFhuWO8U1q
         TngbKWNXTcXjZvpuuZE/PJq/SEsNluXwWE/qIrRy1N584iD02a/dFaiNd936QT6KcoGC
         /zlw==
X-Forwarded-Encrypted: i=1; AL+hErGKKf0hRw3YYjQZ8wuDKX4vZACeXV0OLc0doJyEhQAiga1jfV0EvfT3eMDyt2zU1dFCfRWpYXkplfgXRjo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHQjXM+gRdGa8JbOFPCqpnmqHboH6rMo8WMzUw5nUOM8YaiAKgd
	XdV0wCY2rnkR+HkKLErsD3+Z8kVzNIhaRELbzKraiTVrMXUCVZtRW46EBEaEKcHGbJ1pjZvcKet
	4DGaaEtQbdHujANziJ1mT+FIbOPU7PZG0EtMDgHHmKyxV2PxjFzBpGN+t7+YbP+F0Q5o=
X-Gm-Gg: AZFdTZdZ8J/0vsjC+W6YAykdovAEkdu8Lfn7jBjoUyNjeHqPlspBUPxkCBCxahgyPhr
	wANmXsS66kcLusxsxNj46PCjbQe7HKPipZs5Z3vNiZGYh1MTnPCwenIq0tYLks3rWeQCyXwkG8L
	7RN5BKjGjCeyAdrNaWyXfqcxTnJpGNcAfjqGR9DPWe8eBQJrMkhPjPP1/7jYrqjh41L+UbADj0r
	3EOGMW1OD55FRCyozGKJy57BaWaZEedGAlyASUqCgF7EsXiVpdiwVkE20KwbBImqEP1RGmt8Sli
	wfT6anuaEQDz1jO37jdYHeF4swniiFl7w2fuq0h+DvZ5f0NdbwEAwYOdQ7ONx4qHZlTsWaUMBCm
	ohKuYsBGf0nZeVTWRA/+3UHPkSz0LOQHhVyewyWzF1wlU2cF+Uu7UBiw66EYNpWCIhhaWCMyXky
	QClpom2+jSwdtrMBaU3dr68yEgNSQeEWn6WRN0riZ415fZ945tYNAzEnKE0bh0
X-Received: by 2002:a17:903:120b:b0:2ed:1b26:2bf5 with SMTP id d9443c01a7336-2f47ba082cdmr8298595ad.44.1796946153642;
        Thu, 10 Dec 2026 15:42:33 -0800 (PST)
X-Received: by 2002:a17:903:120b:b0:2ed:1b26:2bf5 with SMTP id d9443c01a7336-2f47ba082cdmr8298445ad.44.1796946153182;
        Thu, 10 Dec 2026 15:42:33 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d8d513csm3155155ad.10.2026.12.10.15.42.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 15:42:32 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Sumit Semwal <sumit.semwal@linaro.org>,
        Philipp Stanner <phasta@kernel.org>,
        linux-media@vger.kernel.org (open list:DMA BUFFER SHARING FRAMEWORK),
        linaro-mm-sig@lists.linaro.org (moderated list:DMA BUFFER SHARING FRAMEWORK),
        linux-kernel@vger.kernel.org (open list)
Subject: [PATCH v3 2/7] dma-buf: Add some cleanup
Date: Thu, 10 Dec 2026 15:42:09 -0800
Message-ID: <20261210234218.19900-3-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210234218.19900-1-robin.clark@oss.qualcomm.com>
References: <20261210234218.19900-1-robin.clark@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA5NCBTYWx0ZWRfX65157Rk6HKjj
 +30f4IjGyPDHxERrSnlts0j1sQeft/EUtzp+jDRZWhKThwUyhjM1UpA2sJN7GfzVjEUWyNjZb+Y
 4H2bKGgJ4C+zAhOyEyH69O+siLFtMt3RFLx0zX98YfIsYQHGYTIAYNAmy0CvYbEWy4PjwDrxmw7
 0owFOfmb4XorarDts5oSLbtY6aJWQFwNG43nRytVFJAlXMmnC1Zi5yVtHNV7/zDXpUs2mE0BaYj
 8FP9tW8gaChRbErIGBbhpOmFuANrt8kQQqSc49ItP4WOi8tZLE2LtrUcJ2mNfQ/dDFvcIbeZ34d
 /A2YNw0blSxaoLh243OvtLa4zvIooESPaVqmIkutUnaW0HQaKiDGg/VYypOMas51J67ykS8TRnQ
 nKxdo7hQrLKPmRc155Hd9fiQxlm/Lnsyy8jrU2Tl5S3TJOquhwbtcGwuC4bhhAHlvqMqdbIQ241
 Bw9kRx8Z3wCJaEo9DXw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA5NCBTYWx0ZWRfX455QheNSZGIH
 eJYhKDzR4HkxxnmutrOy9t8n7xHexug4+Yf8McLa0pnzwa287A0CYJTqSR5wPxbHc5e/zXe9OW2
 zapXjjEu89EVX3U+75iFf/7m9CWpaFY=
X-Proofpoint-ORIG-GUID: B0P1_8hmzbxlUBE0OOE9nGpWzdxOHFp0
X-Proofpoint-GUID: B0P1_8hmzbxlUBE0OOE9nGpWzdxOHFp0
X-Authority-Analysis: v=2.4 cv=F+HC5ahN c=1 sm=1 tr=0 ts=6b1b38eb cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=VOolQKjqcHa52rGnd3QA:9 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 spamscore=0 impostorscore=0
 phishscore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100094

Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
---
 include/linux/dma-buf.h | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/include/linux/dma-buf.h b/include/linux/dma-buf.h
index d15b2b31d3c9..16c026524578 100644
--- a/include/linux/dma-buf.h
+++ b/include/linux/dma-buf.h
@@ -571,6 +571,8 @@ void dma_buf_fd_install(struct dma_buf *dmabuf, int fd);
 struct dma_buf *dma_buf_get(int fd);
 void dma_buf_put(struct dma_buf *dmabuf);
 
+DEFINE_FREE(dma_buf, struct dma_buf *, if (!IS_ERR_OR_NULL(_T)) dma_buf_put(_T))
+
 struct sg_table *dma_buf_map_attachment(struct dma_buf_attachment *,
 					enum dma_data_direction);
 void dma_buf_unmap_attachment(struct dma_buf_attachment *, struct sg_table *,
-- 
2.56.1

