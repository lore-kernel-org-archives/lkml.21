Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999122;
	b=wWdhZtbCYaMiYrWLZwxNkmS7zWyISxCNszHqoRqynLUuqoxHWvtGEalx7+ooji3whoV0
	 KT41v7aTXzj9mzCT4CLlZPfIvUPSCof605pSkPpfd2+QZaMhN9cK1ls5i4HEtxwoCcJVZ
	 H1SJhQ2gKLVlUcEtzeS5yFxrQemi53Ez3L6PPDvnxyUPBjnEtSIW3sbeuTqRV1MiD/mkj
	 8MPkpyp5XAiyV1Mr+Rv5xq++S1QH/B1upFt+JHdZkhydNnlHzb4YiRy1RUlT7D+QkDInL
	 eQBfl2BONSZnIsRrTDH3XboNVkFbrE9ltPZ7wpR3uOgSWAU6uZK+Ha5us5X7IE0vP1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999122;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=n8tjdclN2fR4yoNV5OayJSk6RqFL9Sv8wIn0uMYt8sc=;
	b=jW0mdPXdf+omzFCJr3JXIZabJSGpd4bINeja4y1MCrf82LLrU7BRWigLFq5XDnDLhXxR
	 tSm4tYbCc4U8zVBrA2qvsVylFIcOU1KZBjXCsGTpNty5cHAMV4KB0EZNRs4hNFhUHYwTz
	 IQ4ZmcInjXl8TgXRjiKpOJnjBjMcnkgOLY39zuSD8xFTLDlSqj3TN/pKvl+8LsOsPowcE
	 ZqPQ/zIMj9n6AY25Zsl0x0svF1yS6+1J53Xe83QqVQls92tAqQyWnFHdHRqY2O51Xm/5n
	 a1w7+zd/f9WVqZEYBbPGu7SJeZ3b+2wqWC8ASP34s0OuoFQySRTyVu0AA1ZY6sgRnLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=tO0qtp6j;
	arc=none smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D16F8606A33C
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:25:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D16F8606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=tO0qtp6j
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-5364042eecfso12667941cf.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:25:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796999121; x=1797603921; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=n8tjdclN2fR4yoNV5OayJSk6RqFL9Sv8wIn0uMYt8sc=;
        b=tO0qtp6j5MfNlOfR9Id/qtrJBt4ZaFG2UuC2PQs1+unTY9A55jlw7KDYDc8v7rvw4Y
         CN9ZimkbOCQbGmWItDOyaejH05lGdQregTomRs6yNvtPTXYBDhq7FBq6Mgz9Lg22zQS7
         nslQXOKmVArcdkzEnlAzh3bAz9B+0QPrRZ+UZoCB7t2npr5iwetKFrf2LmNGcR2GFQrb
         cFmlIi7rswckPUF13WEoRB+bfskvSOGgnFlyUUbzq1+TLXNOKsmWAum/D2e3MYtByjsR
         Ub4z9LkL/heN5P3wC5bLil0PSYzkEzGn1Je6dXWQrbRApjdAlpXxUX+cFolNXDNOqE9+
         P56Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796999121; x=1797603921;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n8tjdclN2fR4yoNV5OayJSk6RqFL9Sv8wIn0uMYt8sc=;
        b=BUNGzaEJSa99/x4h+Jfv1mubGFfF53KW3l9Gcp2xoofABOey+XDyp/ONO8qWiEdCBA
         lDFZnxZNt75UnTW61JNrarI9T0YVsPte/sDStw6xjNiz8eNKUC3b+gys+XYAzV2DRt9d
         p1axkfV/h02mm7NmqYl3fvr55sFMqhMnPOjwDlEnI0a8SvwX8BPsHueJxtii8ZyCht9Y
         EEnz5hajVMDP/MjLoJOA0mrEREcbo6jen5NtSAxfuUaQLYMAsnpHv3DbTDxp3ZpCzYD3
         GfU4mZE4iPUYRNHmp/wGeBqhnfaM55cqEJNfLHZw6fChLimge7FaDKr4N0/z2ci3Vhqx
         I2sg==
X-Forwarded-Encrypted: i=1; AL+hErGtomfVJYdqz8vIa0gkLsSQfL6XPyenKaJ8nKoOcuq+W6oi1Hb7lpxIPnD/mOrOCUlcBA+3yAGeDSdqe8w=@vger.kernel.org
X-Gm-Message-State: APuU4Z9z8yzxpf6O0ox/vxmm0ypU/2/T7Yqb0ORkMdZ2cK3oxFfLBY/n
	aR3+2rs5gI20KGyngF0CLRBVrL81fP+G+yKZylD097BkCoskleKoxPPEVmP5/SLHATbCOX2d0ms
	6EiH/EaY=
X-Gm-Gg: AZFdTZcM1dorXR/9e9btrkC9fVrTtyFUrGw5D256RHU8hSidEEUtN9gM0FQcXRomF4h
	j3ocNL0CjAGUD7cZuzQW/aOXDLfxJT36PSoNTuCZJla8eQ+pc6QjY6PrmHuMoG3Hgm5zI76tagp
	lTd2PgFtKB3FzET68QVt37zEpfpIWIiClSW/rnQ0tMnzvYf/C3v8JjziejfbM8BPaI3AFaArGmz
	ZPDN9KfKv4pECT07pIsloRBWHutbGrSnxK5Bg+F9pAQM7hzSwEcaL2SDmKxowES1NwpHjOw6gPU
	A+WdKcXAmblWC8rQXBNLO3zMoweqvWzGNQ+uD5c0yH6OP+cASZC1BIASIO9A4lUzmrlGfAkC0r4
	7w620IlFOh6c/Ovo9hUuWQu0Pzd5tIbDntaZuJkJdJivKqePLndeOAO8Fcjb46QqefkBU0oHEnu
	AxVhhe+UL+p0rJXXqYbAVD8nnB5nSDEqkRfubdMBeGDHpNlSoxK7OPC7z2r/91+zigevqMGtMXH
	WBmaOFYlbyXFi+Nc9pmX8mzPAecl6+6BCKSh5+OWCIWVBNz1rJ0z3EIxwwS5fCUFlVmpd6hKx1M
	bvB63kumOdtUKreMxL+BcLK9fo13UQJgS10cPttjUTDXechbjvDrY6XQ//o3dS4bIZElFivy
X-Received: by 2002:a05:622a:164f:b0:537:b9f5:cd69 with SMTP id d75a77b69052e-55e9913a0d4mr53422481cf.75.1796999120607;
        Fri, 11 Dec 2026 06:25:20 -0800 (PST)
Received: from localhost.localdomain ([2600:4041:5c28:200:c579:420e:c171:2146])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3efcd95sm22146616d6.36.2026.12.11.06.25.19
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 06:25:20 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>
Cc: kvm@vger.kernel.org,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] vhost: log all IOTLB segments of used-ring writes
Date: Fri, 11 Dec 2026 09:25:19 -0500
Message-ID: <20261211142519.94248-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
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

From: Andrew Stellman <astellman@stellman-greene.com>

With a device IOTLB, log_used() stores the segment count from
translate_desc() in ret and then reuses ret for each log_write_hva()
result. The first successful call sets ret to 0 and ends the loop, so
when dirty logging is on and a used-ring write spans more than one
device-IOTLB mapping, only the first segment is marked in the dirty log.

Keep the segment count in a separate variable.

The issue was found by Claude Opus 5.5, Claude Sonnet 5.5 and Claude
Haiku 5.5 running Quality Playbook, an LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex), and this changelog with
OpenAI GPT-6 (Codex) and Claude Sonnet 5.5; both were reviewed by me.

Fixes: cc5e71075947 ("vhost: log dirty page correctly")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested on mainline b3b75d4f18c4 (after 7.4-rc6) in arm64 QEMU with
KASAN: with dirty logging on and a used-ring write split across two
IOTLB mappings, the second page was written but its dirty bit stayed
clear before the change and was set after it.

A reproducer is available on request.

 drivers/vhost/vhost.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/drivers/vhost/vhost.c b/drivers/vhost/vhost.c
index 241a2e2a6e24..2fa4e8a46a41 100644
--- a/drivers/vhost/vhost.c
+++ b/drivers/vhost/vhost.c
@@ -2625,17 +2625,17 @@ static int log_write_hva(struct vhost_virtqueue *vq, u64 hva, u64 len)
 static int log_used(struct vhost_virtqueue *vq, u64 used_offset, u64 len)
 {
 	struct iovec *iov = vq->log_iov;
-	int i, ret;
+	int i, n, ret;
 
 	if (!vq->iotlb)
 		return log_write(vq->log_base, vq->log_addr + used_offset, len);
 
-	ret = translate_desc(vq, (uintptr_t)vq->used + used_offset,
-			     len, iov, 64, VHOST_ACCESS_WO);
-	if (ret < 0)
-		return ret;
+	n = translate_desc(vq, (uintptr_t)vq->used + used_offset,
+			   len, iov, 64, VHOST_ACCESS_WO);
+	if (n < 0)
+		return n;
 
-	for (i = 0; i < ret; i++) {
+	for (i = 0; i < n; i++) {
 		ret = log_write_hva(vq,	(uintptr_t)iov[i].iov_base,
 				    iov[i].iov_len);
 		if (ret)
-- 
2.53.0

