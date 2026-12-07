Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796676592;
	b=JOrpdKGH56cGPzP3NJtfpw6lq4nq6D3SDRenYJCEx4yv/l2BZB37LU2iZol2fq//wsko
	 RKhnuoqMkRn/eppCZnYrqKRQ67iqq24deqEPjbm3B2a/lwmzOS4c83+19+pUQLTE30lUd
	 R0JrFKb/KQFZZ8aWXE8zRvxT8m0vtyNtQdNW3JUqlGegxdYyoBmYIxaUyt3q56J6VdkCX
	 2vNKGtFp/Ud7xWbdw+Cex4kzq9m1iQw7cOE6YbONvdE0v9Ur0ftb6MV1eXjArYUnF4l1B
	 740XzOBXsDPJqRjGS0F1GGQcs8/V4qlW7P989s4zyrbAupxkqSKw0q2tZrkRrHOgt5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796676592;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Cn8vhYpc7QqREb8aUNKhFnR9SEUr8lukOmhldoem1ug=;
	b=Umx7aMEQevvuD9AO3Z3AUGMjeedEI2iLVFW0zu3QbdcGIQYLL4YAcWDM4krtIH85vuew
	 TaNhBHXztqLxJka31iQ2FK6UECP/q7KzBy8Bcf7UNb6r2Ygro1D/kgA0JinxcE2EU2Ljn
	 PpyXspteRt9xriezGYkTLB5ooneLEoN6Cy21nLKPh6zrTgwm5C6bTj5pwpSPp3SksQfOi
	 t64rQsWK/hQOG4vDAc+ihgw0c0kare7uzMhatHoUE0cfbDuMz8iK9qvUD3XN/+O3yx0OO
	 HWW+kRpQB25E8HQt6Up5VFvaOyzppNLwkEbr2/L2uhlNba9R+TkSBxRjC3iw326L7Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=GZ0wQvCT;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=Dk3bilnk;
	arc=none smtp.remote-ip=125.209.209.16
Received: from cvsmtppost104.wmail.worksmobile.com (cvsmtppost104.wmail.worksmobile.com [125.209.209.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A51F606A32F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 20:49:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A51F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=GZ0wQvCT;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=Dk3bilnk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796676589;
	bh=8ZgJat4lXEerBboC/SEn68PliEck8JVLLUtInINDy10=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=GZ0wQvCTe0dj3lMTmzrlskwVe54o8jDBcVc8mQW/hedYV8GdKS93szfvZXIul+H8w
	 TFO/tyQzs+tLW7/4fspkzRPF7XAvx/+PiXAS1ucEqtkuz1CpX1WiKRwnQgsFycmUAg
	 tSQW2ma3jsJ1i7yiMnI59xsdyRRuWfg50qA6Jy2msVBm2xIKL+UvAZRbaS4vbFKse1
	 zISlTFpfrfrVKwdb1t8/53aUvA2vNE9fDb3s6HENrfT3PYr5DlRlml5RkuLKorVM8a
	 QtW6RMQjENhYRFNejXg2Js0kQqUPYd5SiRovuXVmtCQfR2NzzposDE8o7jGlgKM6Zn
	 OnhIJFAk0Zq8A==
Received: from kr1-hmac-real-1 ([10.174.201.129])
  by cvsmtppost104.wmail.worksmobile.com with ESMTP id FRIV9KCbSTu9HZiC81X6wQ
  for <linux-kernel@vger.kernel.org>;
  Mon, 07 Dec 2026 20:49:49 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796676589; bh=8ZgJat4lXEerBboC/SEn68PliEck8JVLLUtInINDy10=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=Dk3bilnkyUINJlqrAggVw0b8Gh9spTzoGObRsBUaRx1/SWLUSXZ9ezYe4/b3OInvT
	 egpxx1KByRzw7hlj5kZ869lEU4EEOhc9lQ0XY+bnqrKeBoxy4lIhqLMvM7DPlmFMih
	 1lBqPjT+u4q7HckiJbNT380LRJn8wKKDl5WaV/NddqG1qJ7e+cgQO0wCQnOOLY5PRg
	 66ldmKBDlfXPqL5N2uhx1ot2eAnGjCT9xvS3EXosNOYSS6Go+QlthDyUoTI3ckWDhG
	 x97xbmvbVfK9aZbrF5bkDEcppR3CPH1G/EEJmizedB0AWwJtD85AThvVjQvuPlxG0O
	 pHYYqUdZ/k3CA==
X-Session-ID: W8rQvr7sR3ellbVf6zM3vg
X-Works-Send-Opt: wXYXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjAiYKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: IdndFoMlFqJZ+HmlaAud+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp104.wmail.worksmobile.com with ESMTP id W8rQvr7sR3ellbVf6zM3vg
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Mon, 07 Dec 2026 20:49:49 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Jan Kara <jack@suse.cz>
Cc: linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/2] udf: reserve an extent slot before insertion
Date: Tue,  8 Dec 2026 05:49:48 +0900
Message-ID: <179667007695.285824.12257753503791090586@skku.edu>
In-Reply-To: <179667007695.285824.9843629107973857081@skku.edu>
References: <179667007695.285824.9843629107973857081@skku.edu>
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

udf_insert_aext() shifts allocation descriptors before it asks
udf_add_aext() to append the displaced final extent. If allocating an
indirect allocation extent fails, the existing list has already been
changed and loses its tail.

Walk to the end first and append a copy of the final extent to reserve one
descriptor slot. Once that succeeds, walk from the insertion point again
and shift each extent into the already reserved space.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Suggested-by: Jan Kara <jack@suse.cz>
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
 fs/udf/inode.c | 35 +++++++++++++++++++++++++++++------
 1 file changed, 29 insertions(+), 6 deletions(-)

diff --git a/fs/udf/inode.c b/fs/udf/inode.c
index cd0a712346c1..2f5462282345 100644
--- a/fs/udf/inode.c
+++ b/fs/udf/inode.c
@@ -2394,24 +2394,47 @@ int udf_current_aext(struct inode *inode, struct extent_position *epos,
 static int udf_insert_aext(struct inode *inode, struct extent_position epos,
 			   struct kernel_lb_addr neloc, uint32_t nelen)
 {
+	struct extent_position end = epos;
 	struct kernel_lb_addr oeloc;
 	uint32_t oelen;
+	unsigned int nr_extents = 0;
+	unsigned int i;
 	int8_t etype;
 	int ret;
 
-	if (epos.bh)
+	if (epos.bh) {
 		get_bh(epos.bh);
+		get_bh(end.bh);
+	}
 
-	while (1) {
+	while ((ret = udf_next_aext(inode, &end, &oeloc, &oelen,
+				    &etype, 1)) > 0)
+		nr_extents++;
+	if (ret < 0)
+		goto out;
+
+	if (nr_extents)
+		ret = udf_add_aext(inode, &end, &oeloc,
+				   (etype << 30) | oelen, 1);
+	else
+		ret = udf_add_aext(inode, &end, &neloc, nelen, 1);
+	if (ret < 0 || !nr_extents)
+		goto out;
+
+	for (i = 0; i < nr_extents; i++) {
 		ret = udf_next_aext(inode, &epos, &oeloc, &oelen, &etype, 0);
-		if (ret <= 0)
-			break;
+		if (ret <= 0) {
+			if (!ret)
+				ret = -EFSCORRUPTED;
+			goto out;
+		}
 		udf_write_aext(inode, &epos, &neloc, nelen, 1);
 		neloc = oeloc;
 		nelen = (etype << 30) | oelen;
 	}
-	if (ret == 0)
-		ret = udf_add_aext(inode, &epos, &neloc, nelen, 1);
+	ret = 0;
+out:
+	brelse(end.bh);
 	brelse(epos.bh);
 
 	return ret;
-- 
2.43.0

