Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530414;
	b=Ae3JgyAMf/Xk4hrSkWKgegmYKqNdjBNrx97UhxSAnSb9BhVA2ZQO62qaZOM+VnrZ2hoh
	 78pFYGeG3V9enhirNpQLJvZ+LuQX0rpDS5V6SSJGKU4N3QH2YGM8k7NsdIwGrSL0NBeDS
	 Q2852QB7f+gm0lYs3H7O6EXkeWhsWbX8RoRZJX+KHxu0T34/e3PrigUWvm7NOQjnHH2cY
	 zhOrdryQ1YqvKNLIZQRzOlrhs5qNEa8xHBfN1TCuZQd/PRDIoee5VPV1usZqA76E2Wdcu
	 x/jMKvwShetOO5rd9sglFcrimTsr8pExsS3UzjgNBIwkU1+7H13GAZIaIEhxi4jjC/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530414;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xf9l09kqHmHGtqvA+Pokhb+zID4To6Qi+HlUp3U+XsA=;
	b=WxSf3Ncl0uWthXAUUqfamcXRFkzo1A/0U8YIE9o/qXfGB5vq01yj3N5CMwrAyBfCN9b1
	 QGhm7k9X4LXPrwicPlE/tzfpCcPtBRxB7jo5ACUwA5JeliXi2NhKmfF2L+u7R0/Mcsrpf
	 YdN/+sKGvOYYOB+ku16QaIgUCsZi0/CzO6CIS4XQa3juLuQ9ARrvIZ9gjdGKTetAkNw9v
	 NetMjtFlfDGNi+a0p+p8teiJQgcWBFnlb5jzUoc8YZmNxV2oxOpdhN6OECY+W5aLMXpT3
	 gy5cxB6htt2EvbqrkqUtY9pauFHd8MVh7A/A+SaIKf4djjRQKSC1WRHrezUx8AR6bRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hfo63H9q;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TrKdi9+M;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF796606A6AB
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:00:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF796606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hfo63H9q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TrKdi9+M
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8hHL4074215
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:00:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=xf9l09kqHmH
	GtqvA+Pokhb+zID4To6Qi+HlUp3U+XsA=; b=hfo63H9q6WIqsYAnRVxuN0KpSpY
	fuCMQsfmV6wfY23+yA/0hSxSJ2Sjb666OiUJOYEn2uIxScZcGZPSswPZK0GReoLK
	9UpxHl/gPJFAWYX4s8uOGyKtEmarDF3F7pmuFM0Stf+q8qvl06BRXoWhUPCmR/pQ
	ZId9krWalDTRHaXDf9cThVAXpI0yFfY4OibCjLhNWRzT98Hu4gts+3UKPMb14RpJ
	ibHOJVbbnJ8ofqx970TgoT5BAX/gFznphMyZKYnOxURJsLr8EgpycIbWco+GOa/S
	wV9H1bJeIMFZ8uglwwxWCcoNBHPcCdXcYH7lIWJRQFFBMVEH1uuwVBkMWsw==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmhq68v8x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:00:12 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cdb86c39250so719038a12.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:00:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797530412; x=1798135212; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xf9l09kqHmHGtqvA+Pokhb+zID4To6Qi+HlUp3U+XsA=;
        b=TrKdi9+MkYpo/qh0AYDPFUs1X296ur2I1EQem70Y2lFivLNbZlFy2fF2JDa50CQ5yo
         wms9RGj8Qu1pz7aNAPdqE2FzwiMMAM5xt+Oyb2XVHiAwYzoxsEtbNzm7ndGP+328rTxA
         H7/L6NEtpgbYXTXKMHAshAefjge6L17NAKz2KSZo1PQk4/8UDJN4iok9bsdWWi7jDXim
         zu+qBh6MpYO98capllsD3jG8RbAR7c3Y/5J3+lsL1cju/LuQbRzIYvD8tHsUaOdBy1s3
         XT54OHV6r5IXPgDgWFm9HwOoF05zf6gFVDNY4RdZIUvnZQ+Lq60OczJ6oZz2G5gJpCek
         S0bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797530412; x=1798135212;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xf9l09kqHmHGtqvA+Pokhb+zID4To6Qi+HlUp3U+XsA=;
        b=ULfHg+vqSLFWSglyl1MKkVhM40Ub0sFvr6XI0B5SENjGxWaZHkD5hLjim/bC7cpmA/
         RgrVnQV9uT+ZksU0oCSTsufYFnxI31bbvwJ7F8wgtyANbUuX1QBNcgxkmQ1NW2fBFxzx
         nDm2yHeiZsiO9d7lO/FDDKac6W24POyNdDkJlaSBcCWLDpozycI8XQwzhLXcaYOOv5y/
         YuuGAh9UFCDOgKNvt1o/73N9SJimitBAlh1I4OpSrPyS7rVlPXP69cp675xUgV9XXrhY
         aii64vULP7cd3P+C78ctYyt1E09I2/Os/3O3aYxQhrNwHuX3nwTkC87vFTZWYtEi1IZ5
         iwvA==
X-Forwarded-Encrypted: i=1; AL+hErG5T0BtH+NZ0isHptghfyjMr0R46VTodi7HZdDKLIhdgqvLHJ/prbT9OULaXIpWlr4VmKAwgBBbLc80HUo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFHmfwYXXIptbpX34AxoweX6pYOsA44Upcj7gRWgeER2zhn6Kir
	YMgBxefZyWn6WT4hJYzd6ci83dT+VA3kCkkjdZwXKNLg1Bh5FQp95L82KNyJ6i4kVUx0R9OLJ/N
	SQmPTSv3FXdQxfhR9HvRffYbw8GrwvzTm90yRlPjnZwdiVayQPCDB7zLyQgHPlildLss=
X-Gm-Gg: AZFdTZfdjbg2Kg6okH70sibNtdYbyH9yQ2furF9pwMK0QZDiSWQgv7uUqeVp7z2d1zr
	jqkwZO0wo65BGmsXAC28NGu0kbaG0Tc9rJdnmdx7a3gLUV6l4ps0ZD1IUkC+ulnuajimsHjOkuL
	vIVGEze03dP8KiDoOfFw6Q1/dAoalYMsLS5Au+tHW7ZvJf2Dd4FrzcXAneO6B+JfKJ1M5x4d0QH
	11dLfpWLRIwNzCDdvbX/gR9AH2n5lniaWLn1B02OGCs0mpD9NonKJfNY8hxW03vR/mF5rE8y+Nd
	ltkdvMWuViKc3nBu8zQtLIZ+Mai24MeIMAlTlf3e+mQVsMRg7cez7LItcb1MNsYfWtMpXhopDGO
	UL/zfgE/LKQjaYBA0l2ZGDVlIR/Bpvis1huwPXr1aVKYg9spF2XVGN4or/tkst0hHrUrAqFCd0j
	V0BcqnF91rkGkE4b+UKwDTkr8MBgWnp5hMLYRp2puBDB4CwnlrH/qQMQpJheeS0iDAU50od+4=
X-Received: by 2002:a05:6a20:7d99:b0:41b:2405:ce55 with SMTP id adf61e73a8af0-429eb19b168mr2725141637.78.1797530411586;
        Thu, 17 Dec 2026 10:00:11 -0800 (PST)
X-Received: by 2002:a05:6a20:7d99:b0:41b:2405:ce55 with SMTP id adf61e73a8af0-429eb19b168mr2725088637.78.1797530410985;
        Thu, 17 Dec 2026 10:00:10 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce403c9413csm317482a12.8.2026.12.17.10.00.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:00:10 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
        Daniel Almeida <daniel.almeida@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Sumit Semwal <sumit.semwal@linaro.org>,
        Philipp Stanner <phasta@kernel.org>,
        linux-kernel@vger.kernel.org (open list),
        linux-media@vger.kernel.org (open list:DMA BUFFER SHARING FRAMEWORK:Keyword:\bdma_(?:buf|fence|resv)\b),
        linaro-mm-sig@lists.linaro.org (moderated list:DMA BUFFER SHARING FRAMEWORK:Keyword:\bdma_(?:buf|fence|resv)\b)
Subject: [PATCH v6 7/7] drm/prime: drm_gem_prime_fd_to_handle() cleanup
Date: Thu, 17 Dec 2026 09:59:53 -0800
Message-ID: <20261217175957.31567-8-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217175957.31567-1-robin.clark@oss.qualcomm.com>
References: <20261217175957.31567-1-robin.clark@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3MSBTYWx0ZWRfX7aSKtzDyEuwI
 uYPRSIX7GA1bbx62r3Mj/EAFMI9BsMi6PCLWJGXwvA7Wl6kn0vFnXmveyifDTIE3WKFFRHS7qCv
 CyLH8FY8AyVimTZplP3LhTAWJ0UhVQ9Xz0A8xG6V27D1zGhHXQ3ef398Wg9wIU3JzEAT1avFBKN
 YrqbITJl/tQkXPXxKo+xdpQp5IgZwsf0xkgmA0WzvNxaTVOeIub74Fe+PuaS7yyeC9g9BEHGg/q
 VIpwAuiLUgYzZUL7gBAFUPZgDF03UvWCX3PJbG3NIr3SFh3KZ/eufHbKt2xjZ8j2E5UdWiW58q3
 Hj2RUKLGzjEvPdnaw9xu+TkCZ1Pkq7fVmQi6WEc1ygub837cAMbu0JpvXT4r4QAGFXUP01UgHjg
 Zpj/oZoDOUm1jMMJHgWiXQ17XA9rRMNIDYDV/bIjDoWtO2hCXyrcbyfpj7fBHu4emqahkFmkeJk
 pv/9rqc/V88wVjEH1dA==
X-Authority-Analysis: v=2.4 cv=fK+sTpae c=1 sm=1 tr=0 ts=6b24232c cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=0uYkMyxElRNnw2QMl1UA:9 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3MSBTYWx0ZWRfX3gPhapZdk7aJ
 H1CMUyn2xaCoVGZU0I+PMEdTLzMIeDvesgbXAh/kgsIVwtD7DQ+WUKfwgYR7aiVlcspI+IhP/cb
 W03mdUnJFTFmV4gA2pTfKfUAaplEjVc=
X-Proofpoint-ORIG-GUID: qC8AoX4zJnWzeZsnCBrV8Hbj-CUyWrof
X-Proofpoint-GUID: qC8AoX4zJnWzeZsnCBrV8Hbj-CUyWrof
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 impostorscore=0 suspectscore=0 phishscore=0 lowpriorityscore=0
 priorityscore=1501 spamscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170071

Re-work drm_gem_prime_fd_to_handle() to utilize cleanup helpers.

(The diff is smaller if you ignore whitespace, because of the extra
level of indentation scoped_guard() introduces.)

Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
Reviewed-by: Daniel Almeida <daniel.almeida@kernel.org>
---
 drivers/gpu/drm/drm_prime.c | 85 +++++++++++++++----------------------
 1 file changed, 35 insertions(+), 50 deletions(-)

diff --git a/drivers/gpu/drm/drm_prime.c b/drivers/gpu/drm/drm_prime.c
index 260ab3accc54..fdb846247eff 100644
--- a/drivers/gpu/drm/drm_prime.c
+++ b/drivers/gpu/drm/drm_prime.c
@@ -293,68 +293,53 @@ int drm_gem_prime_fd_to_handle(struct drm_device *dev,
 			       struct drm_file *file_priv, int prime_fd,
 			       uint32_t *handle)
 {
-	struct dma_buf *dma_buf;
-	struct drm_gem_object *obj;
 	int ret;
 
-	dma_buf = dma_buf_get(prime_fd);
+	struct dma_buf *dma_buf __free(dma_buf) = dma_buf_get(prime_fd);
 	if (IS_ERR(dma_buf))
 		return PTR_ERR(dma_buf);
 
-	mutex_lock(&file_priv->prime.lock);
-
-	ret = drm_prime_lookup_buf_handle(&file_priv->prime,
-			dma_buf, handle);
-	if (ret == 0)
-		goto out_put;
-
-	/* never seen this one, need to import */
-	mutex_lock(&dev->object_name_lock);
-	if (dev->driver->gem_prime_import)
-		obj = dev->driver->gem_prime_import(dev, dma_buf);
-	else
-		obj = drm_gem_prime_import(dev, dma_buf);
-	if (IS_ERR(obj)) {
-		ret = PTR_ERR(obj);
-		goto out_unlock;
-	}
+	scoped_guard(mutex, &file_priv->prime.lock) {
+		ret = drm_prime_lookup_buf_handle(&file_priv->prime,
+						  dma_buf, handle);
+		if (ret == 0)
+			return ret;
 
-	if (obj->dma_buf) {
-		WARN_ON(obj->dma_buf != dma_buf);
-	} else {
-		obj->dma_buf = dma_buf;
-		get_dma_buf(dma_buf);
-	}
+		/* never seen this one, need to import */
+		mutex_lock(&dev->object_name_lock);
 
-	/* _handle_create_tail unconditionally unlocks dev->object_name_lock. */
-	ret = drm_gem_handle_create_tail(file_priv, obj, handle);
-	drm_gem_object_put(obj);
-	if (ret)
-		goto out_put;
+		struct drm_gem_object *obj __free(drm_gem_put) = NULL;
+		if (dev->driver->gem_prime_import)
+			obj = dev->driver->gem_prime_import(dev, dma_buf);
+		else
+			obj = drm_gem_prime_import(dev, dma_buf);
+		if (IS_ERR(obj)) {
+			mutex_unlock(&dev->object_name_lock);
+			return PTR_ERR(obj);
+		}
 
-	ret = drm_prime_add_buf_handle(&file_priv->prime,
-			dma_buf, *handle);
-	mutex_unlock(&file_priv->prime.lock);
-	if (ret)
-		goto fail;
+		if (obj->dma_buf) {
+			WARN_ON(obj->dma_buf != dma_buf);
+		} else {
+			obj->dma_buf = dma_buf;
+			get_dma_buf(dma_buf);
+		}
 
-	dma_buf_put(dma_buf);
+		/* _handle_create_tail unconditionally unlocks dev->object_name_lock. */
+		ret = drm_gem_handle_create_tail(file_priv, obj, handle);
+		if (ret)
+			return ret;
 
-	return 0;
+		ret = drm_prime_add_buf_handle(&file_priv->prime, dma_buf, *handle);
+	}
 
-fail:
-	/* hmm, if driver attached, we are relying on the free-object path
-	 * to detach.. which seems ok..
-	 */
-	drm_gem_handle_delete(file_priv, *handle);
-	dma_buf_put(dma_buf);
-	return ret;
+	if (ret) {
+		/* hmm, if driver attached, we are relying on the free-object path
+		 * to detach.. which seems ok..
+		 */
+		drm_gem_handle_delete(file_priv, *handle);
+	}
 
-out_unlock:
-	mutex_unlock(&dev->object_name_lock);
-out_put:
-	mutex_unlock(&file_priv->prime.lock);
-	dma_buf_put(dma_buf);
 	return ret;
 }
 EXPORT_SYMBOL(drm_gem_prime_fd_to_handle);
-- 
2.56.1

