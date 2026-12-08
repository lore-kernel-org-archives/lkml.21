Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745261;
	b=1ckbefSZW5EIMPGd7D8loTsr5+YZHKwFx1cm8aqZL8P9O1YW4D+Qn7IKsuuFdF4dfCxN
	 slYNe8wfLK16lcJjTBoQt6WIVoOWPT1agm7PUfUvyPKVbtUMucGsdnWVYzoHe+OyjEkiD
	 Ay9HHUNexv9nknnuL5Pc6mpm8UT9u2t8Hxgbzw0KDRvPFORIpb8qq+HScljCdOlmVZf8V
	 D65tWhHBgWWNPRUU2vze4qoCArL2mO6ASj3RTwq103jOvdrhojVbQAE2ZLDwNYMxFfAD0
	 oH1frRm5vCQCBfWdXoggHZpDJAT3zVAcM7o+DYp0cHAp0jGSbMroM+C8dqN/30z+mDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745261;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ouVubwoNvuJ8MPIv42vulazjWub3LBzebPZwTgpOe1E=;
	b=fHTCRaMG8++9EBmQJmbsNcECNZNTsEE1DqcMYTq5x6zaEPPqRfdkxre84ii8GO9QjVd0
	 ulFkfvsF1OpDAl5LZjfYVFr9g1aKZrY+RAIxQhJUSY7snfLHgf42boSrF7fjiy6JUDiCm
	 0j+oanwEooj0GdYqHyIjgMgmliW+hZ1zq/j+9m8Dxr5E4OBALLeh2Oc2+asdpluoSrgku
	 02D986nYT+HwE08649wa/zRikvsulumNuJXIpfSt1IK8w3BWV7xAD8+bljUaq6JgmdM6v
	 6B61oXF1LCpy8UkXNg2DNMCAPvH/RtzEgslpJtBsr+4tFMclusRAOpZCY/uvXVZlkFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MP3M68qq;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CA9E606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 15:54:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CA9E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MP3M68qq
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb64c99d2fso41792545e9.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 07:54:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796745259; x=1797350059; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ouVubwoNvuJ8MPIv42vulazjWub3LBzebPZwTgpOe1E=;
        b=MP3M68qqF6cnCbi+dLCr0pRQvt+eqJ+ToBjr/wDYXf7B6zGV7kOEuw81szRMtTDtm8
         lc2Xfg5chlJbS/V1Q3pMyeGhJ1YRDSkm/ZnPGLAF+0UK2f6B2ggPws5FDeaAmSkP+jcX
         sTr5oZr2L6rKO/SxUJYQfyatY44KU2PG3fiEKJCoRr/spNWjcTTq3ASUrjvJLFY81din
         HIUiv1b95/jddtrZTKx3Y6wUcg4rw5A+PeN1SX4IeqDsZZj4CwaRckwTK/z93zL695BO
         K28ziwzJ0VlentY+WCjyyJTySbFQMVCk5qdf+BTwAweEfWZT0uzjcVeq1kQT0WLdmZI7
         3uyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796745259; x=1797350059;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ouVubwoNvuJ8MPIv42vulazjWub3LBzebPZwTgpOe1E=;
        b=zJpARMNxh3Sq8kf9PIo7LEZKehr5m/QcHC5ZBc6dCA8AxcRfUcfRR5Pj4RLNRq68U8
         bzc3/R6py2r83T/NchVWFlVELARWOInw91uepk335FS+VvH/gdBhBLlQ1o4UZtp78Gr5
         /qb4WJ6Sok6hMzzdbK9psZAvzJKeIfpqt3JuZPg8lLokVQkeIeTX+vEEB88kK/dXaF20
         bROl8nqt8jjzrtdnG1HQKdtSUM53/JzEhUdwX8cV3mi4qDBe1SlhgqpdNfRLZlPKL0BG
         iJOqGICvJRiGTI4vzpDx6GNO/73aP0W3v7UuP5nTygJss7Fn1++Y5FjIZG2E1M4eVeJt
         DDcQ==
X-Forwarded-Encrypted: i=1; AL+hErHA0L5bRMTnWZCBsTXwdcm/xz8/JHIW6/36GNLLazL5MOOZIsCc7kDo5CP9S3fN8qpNovtOyoI7iDxqlpg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/bm/uW4JyOxp7XfbM4FkurjwLDUjzc03zGq6pL0emKpI1B+okN
	nT2Rudmgo8JLJPFt1abAnX3uWB+dCwH+kyT+4J5B297j+Ejy1AY6EWIo
X-Gm-Gg: AZFdTZfifg7tEVvZsNR1tTZLRO60c9NUEcLMwJ+Y97nkLcnMcSK+1kE1qH+svs8N27v
	bHBzWu/G8r/ZSbUExoJ6hWHzM9B3P+SCqHKbKlkimHHfymsFyGrcTI4si9k3m6rTeF83i8Pw+Jt
	S5jsOJozlVHQXm5FK4Q/UNanr7U+VCqYNdsnTwtcSmYqyFio10DpB2Kmv+ViH1XqThZJCYgmYO2
	xh/o00jdpCL7s9RTxAX+7Rk2Lol7/xFSQ+6Ly3HGh/SJZeUXeFpQxQi+H9bjUjbWP225xUkzu0z
	gbGiroeCcwCjbiKWHjd+OXDSgSH3gAOMqM3bi5I1JMTBvAcU1p0oxnhVw7uQ1sOuv6ZPEyeMnlS
	mvDUWGMfenD5rbgAKwnPnJVk2yFD+PcJvE6Gb9JGKzKKm77j4IcYUXdBuGdOW9Ig1aUPIN8vId4
	EJ7dN/R2Exiy3dS0xfscBwr4UUHChphil3i13fU9srPfvDOab4TGnpvz9W+m/c7oRtNIqmes1yE
	AEZpMb+ssTvXvzDKxtzEw7x/ifYNjYrTmk3tlHljCvFf7dzq671QldTk4lZfw6t1vqdMaJDvJy2
	D7BR9oEpqna5f/71xQhlF/+GQOLPW+nYCJySqsmYcmoz638/dUAI8oRNQqVfuA4r1LHllgcwsj8
	95LDR/9Nw/gXtH7/nkw==
X-Received: by 2002:a05:600c:670d:b0:4a2:5ca:767f with SMTP id 5b1f17b1804b1-4bbeb6ef3a8mr288882545e9.4.1796745259387;
        Tue, 08 Dec 2026 07:54:19 -0800 (PST)
Received: from fedora.bbrouter ([202.47.63.86])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ace05sm34949421f8f.12.2026.12.08.07.54.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:54:19 -0800 (PST)
From: Muhammad Bilal <meatuni001@gmail.com>
To: platform-driver-x86@vger.kernel.org
Cc: jorge.lopez2@hp.com,
	hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com,
	linux-kernel@vger.kernel.org,
	Muhammad Bilal <meatuni001@gmail.com>
Subject: [PATCH] MAINTAINERS: add myself as reviewer for the HP BIOSCFG driver
Date: Tue,  8 Dec 2026 20:53:55 +0500
Message-ID: <40741d507b6baae4acc20c39888b1cc1069292fa.1796744766.git.meatuni001@gmail.com>
X-Mailer: git-send-email 2.56.1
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

I have been sending fixes for the hp-bioscfg driver and testing them on
an HP EliteBook 840 G2. Add myself as reviewer so that I am Cc'd on new
patches and can help review them.

Signed-off-by: Muhammad Bilal <meatuni001@gmail.com>
---
 MAINTAINERS | 1 +
 1 file changed, 1 insertion(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index cfce3571ac01..ef2fbaa99f89 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -11965,6 +11965,7 @@ F:	drivers/iio/pressure/mprls0025pa*
 
 HP BIOSCFG DRIVER
 M:	Jorge Lopez <jorge.lopez2@hp.com>
+R:	Muhammad Bilal <meatuni001@gmail.com>
 L:	platform-driver-x86@vger.kernel.org
 S:	Maintained
 F:	drivers/platform/x86/hp/hp-bioscfg/
-- 
2.56.1

