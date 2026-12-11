Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000417;
	b=of1Y5BM44csv7OOM2iFbnUZfdwuUagLzZS/KT/M2UsQWYlgJy52M6DAs0utoXfm9ZIpc
	 Caz2k+M8xL87gzMyBNQNplnpH+szOqxNAU6WKaoeBis6IdFPJ16uY+MU47gkxpoSGZvkH
	 5DDD1pvuNqLiJ4nsmxaJWM8GTJTkp7qytkvsCZZ8N0ytJzyhlZ2NUbuDQIEqVt7k9MCPb
	 /0A+nZHt/hjeKigYAv+GuP3etTr6h1aqS6zfxAgcEfmlYIdRobgeHmfUeKz4DTrUnKXMv
	 RHoQJjsJ1keBZQcCQHDs7m3qVzpodq4vhWbgRAHgflrRyYmn5VmTF8AHkgktxhGqGow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000417;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=USMHMJyqVIti5A+CycrKJEJE3MNIryOq8tiOQe3nMJk=;
	b=ApfizXoTAMV9GnG/g3SAeompfelLDYtHRhFYQedax9hnRFD7+B5//QrJrZQeeX4v0usZ
	 Bw/iws53DbcfYgSWhFkYeal6FlTo11Me4P5C945nYpQXloSdsNGgBS1zFcvnhJp0Dc6Xv
	 2B3tvy6hJMQ+EBf2ty7G6FIP5gwRzz4rfIHHVwzZIQsd2YcZUaPXm32VMLq+pNSj876qK
	 KwqhveAjvNVUqB6ZMe9lXTZogGZA1eQPF0ZRzmtQx/7PXxQk/h/gHlj1n6Ng+1IaaITMS
	 5swbkxqK+ch5NGZ2hOwz87yBNjzZkjkmNVTBTjEwxQi+bSDlqOLpeX/FAPq+dEPQ5/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=HmoM6rML;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD158606A691
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:46:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD158606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=HmoM6rML
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso602615f8f.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:46:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1797000415; x=1797605215; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=USMHMJyqVIti5A+CycrKJEJE3MNIryOq8tiOQe3nMJk=;
        b=HmoM6rMLiD80ogKlVfi/H3tqLdCBZBDKgjarPsrWPREOdcc5U2MYKsFAqSRbZwdxrL
         bDsQFnvDRh/JAip58cC331uoTNj/09ManT+wbzhxdF03XJqAftXiSwVNiDWua3ND4xGk
         5K0YglkkYR4cdpLWmEjpRctZMffo93qUr4fbtvfjH3V6PEIh3Brj1oWX8rAIPmV1g73n
         dwbH2ioMIvLIdwOAX83H5qRAtaSxyxCNiP56sOqz8HM2uGwVQ2xCd/StqvhMr2Ydv6zn
         7HfenuAqTv7JN5VuKj5X6wp1ChnINLc8A4mu16VikhBnMRG1xRV0pUQvKC0WRRBTFn9c
         5RuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797000415; x=1797605215;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=USMHMJyqVIti5A+CycrKJEJE3MNIryOq8tiOQe3nMJk=;
        b=Fgn9YWZId9ajfdN3CCBcAuaYgNvQaBtWw9uvV6WJkaxxOSsjUJB8+XdobYTEmR0wWw
         i6wyuZVcwN6m9s3UyzT+msC0u74kLgbGDJJSwnK9MBbMSkkXK1+idLHUM2p9nhIhmNab
         3BNSADj2/fbua988UgZdGJ7IJljwf8hSwIdgV6ppc9tm3BLschDPKs5yT596pLYhrXAz
         KYxNMT987D6o3EVU3brI4pamF3/fyzlXHnbEKfY2+XncwdGJZ5pYVMFToO6ZWTzGTYq0
         p1i865Un4YrL5XlqJI1Qf245fHQcVuTjeaIjkJtXPj9d2S0eK6EG2eW/TrYe5LQf9V2A
         y2Sw==
X-Forwarded-Encrypted: i=1; AL+hErH3KSEffq/KlWfb5+Wz6RJ6bZmgallTVveGO9jmK8mp/cDBms/c4aZnbEtVRBy47QSNPKCy6vvKjbi4Vzc=@vger.kernel.org
X-Gm-Message-State: AB4q+uF95WjUnvq3tQ/e64EQRfafQQjgOjO1P08UCpO78mM1e36S0ltw
	bTPPPd//+8guxjkX8gZ0rtwjONgbMnjS6D9evd8VmuPMkuBxx6Z3HHs9n6eygBD0lPo=
X-Gm-Gg: AZFdTZcg0nK+GckRdNQPoN74csnANs8dhOLH4LNRL2QRBCsMKlpsVZ4Hr3DowgObiIm
	4Ob023dAy/DIGgI6ddXbGuoB688bwLs+tHD0NqGtVbiRIaMkNTFUpyoloY/GZ75m3/0tyIQMufy
	bfMVLyyOxHUn7NDWPsgz8cCEIXUWoxfT4cUhx6eA5DexCQjJZlmEbLJL7yjQNvb+Z6KrazM4ozQ
	SNtgARPXcCtlmG9UiP9l7moITZu3SDjti9S5zwOFLuIALBeIY/q6DUW1UABvcRwGuHDtkY4rqk2
	vPKiZYFotPySN41xBA1fAJK6Nlo3voCnKmHYc1XOLi7CpLeS+4CFTh+0jspLNGAdoF6gauP4UOx
	d+XHDGH5AkDx5F6Nr4CjwgN+Y0knL3brPlp98iG7eYhUxUAR/Vmh8FxrCctmwxGGnNOtrolYZQf
	jG15Y7IKGTXwW/2R8w2KhRYH/84vQT63n8kwCAtj1zsLkTQ1tILbXIxqjizUCGPZ2ob+goh0Z1/
	7caMRfc+yW1H4qYoKk8w+egr6ODUTIcGqa1xFddBv9yRLmniX27PYojyCuBuC4aQ26Re+5R9MVC
	S8SHvp6aEa35+YZq12zmB+RAu8hhgEo/0dkvCZhU4L9WZmzsQpYf1ypyjiMS3z/z7dTWjzpLLts
	+4FeZSXUU0LIGHSIixAO/a5Bw7f+TtCp5UQ==
X-Received: by 2002:a05:6000:24c7:b0:4a8:12d3:c0b2 with SMTP id ffacd0b85a97d-4e33ea6bff1mr5254136f8f.23.1797000415210;
        Fri, 11 Dec 2026 06:46:55 -0800 (PST)
Received: from localhost.localdomain (h082218129081.host.wavenet.at. [82.218.129.81])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b3450sm6391811f8f.12.2026.12.11.06.46.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:46:54 -0800 (PST)
From: =?utf-8?q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
Date: Fri, 11 Dec 2026 15:46:52 +0100
Subject: [PATCH 2/5] drbd: reject an out-of-range offset when decoding a
 compressed bitmap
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261211-b4-drbd-7-5-1-v1-2-653c98cc796f@linbit.com>
References: <20261211-b4-drbd-7-5-1-v1-0-653c98cc796f@linbit.com>
In-Reply-To: <20261211-b4-drbd-7-5-1-v1-0-653c98cc796f@linbit.com>
To: Philipp Reisner <philipp.reisner@linbit.com>, 
 Lars Ellenberg <lars.ellenberg@linbit.com>, 
 =?utf-8?q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>, 
 Jens Axboe <axboe@kernel.dk>
Cc: drbd-dev@lists.linux.dev, linux-block@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Yehyeong Lee <yhlee@isslab.korea.ac.kr>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3

From: Yehyeong Lee <yhlee@isslab.korea.ac.kr>

recv_bm_rle_bits() decodes a run-length-encoded bitmap from the peer and
accumulates the bit position s across the runs.  The bound was only
applied where bits are actually set: a clear run advanced s with no check
at all, so a peer could leave c->bit_offset past the end of the bitmap
once the bitstream ran out mid-sequence.  receive_bitmap() then carries
that offset into the next packet, where the plain-bitmap path computes
c->bm_words - c->word_offset, underflows it, and hands the result to
drbd_bm_merge_lel(), which only WARN_ON()s an out-of-range word offset
before reaching bm_word_to_page_idx() and its BUG_ON().

Check each run against the remaining bitmap before advancing s.  A single
VLI code decodes to a run length of up to about 2^56, so checking after
the loop would leave s free to move far out of range (and in principle to
wrap) in the middle of the sequence; bounding every run instead keeps
s <= c->bm_bits as an invariant, which also means c->bm_bits - s cannot
underflow.  The set-run bound becomes redundant once that holds --
e >= c->bm_bits is exactly rl > c->bm_bits - s -- so drop it rather than
leave a check that can no longer fire.

Fixes: b411b3637fa7 ("The DRBD driver")
Cc: stable@vger.kernel.org
Suggested-by: Philipp Reisner <philipp.reisner@linbit.com>
Signed-off-by: Yehyeong Lee <yhlee@isslab.korea.ac.kr>
Reviewed-by: Christoph Böhmwalder <christoph.boehmwalder@linbit.com>
Signed-off-by: Christoph Böhmwalder <christoph.boehmwalder@linbit.com>
---
 drivers/block/drbd/drbd_receiver.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/drivers/block/drbd/drbd_receiver.c b/drivers/block/drbd/drbd_receiver.c
index 37ede990e714..c6185f563dde 100644
--- a/drivers/block/drbd/drbd_receiver.c
+++ b/drivers/block/drbd/drbd_receiver.c
@@ -4538,12 +4538,19 @@ recv_bm_rle_bits(struct drbd_peer_device *peer_device,
 		if (bits <= 0)
 			return -EIO;
 
+		/*
+		 * A single run can be up to about 2^56, so check it before
+		 * advancing s: that keeps s <= c->bm_bits throughout and
+		 * leaves no way for s to wrap in the middle of the loop.
+		 */
+		if (rl > c->bm_bits - s) {
+			drbd_err(peer_device, "bitmap overflow (s:%lu rl:%llu) while decoding bm RLE packet\n",
+				 s, (unsigned long long)rl);
+			return -EIO;
+		}
+
 		if (toggle) {
 			e = s + rl -1;
-			if (e >= c->bm_bits) {
-				drbd_err(peer_device, "bitmap overflow (e:%lu) while decoding bm RLE packet\n", e);
-				return -EIO;
-			}
 			_drbd_bm_set_bits(peer_device->device, s, e);
 		}
 

-- 
2.56.0

