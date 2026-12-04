Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796373103;
	b=motcHxw+aXyXKXYeON8VfmzV/z0WXyldl48POY79U4IW4pm/DVUEblcKeen2QG4jCWyC
	 RFclraUexc0VMY0oc/l+BhrV7eej20lVjSQ34bL9iQJaNpTIqNqlhUtpoT/xdodZ7y/VC
	 XjDmll+YcvFRjepntkvvBP9a9Q+hhhSlJQ5of9WPtJ+hGb3mCl1Am1Au8bfk0fpnbqD+8
	 8hZsh5b4evkj+hRNKZWURm5u+zZoSy98bxUkxIggsUG4Xl6NLCH7IDZtH31CXOhGYtE+Z
	 QKaSnNevEsFWaFJ4G0FPLBuEDiTcXwIXbnhHpp2eoumig7CclMv9MZUYBPmOMxrTwjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796373103;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dGnsUdPlXCovpvvRAbUSKoMzaQrcy7ro8TwKTeumKD4=;
	b=x8vFwNv3ppUsqpQuVLUXsmis/tA1t42ZGooYMGa2HNFjFVVfJf6zRiJSP4KexZa5NLLc
	 8G/pBEu6TVXrhRbCTZv7IdHWe3O9hzY1pgr31+g1NWx7Wnj6bhjVwFHW19x6y71s3S8fy
	 1ginRk5z3oEmN6wC4+o25tprWv9NgjNow5nbn5cPBi+nFKY9li3+cr7L/EcybgCrn/JSB
	 Ou5eItR0HAsts1WkK9OWmqo4+XmxJVknjUQq7V12RtBGp3OlsdQv6QptWm+2boG/6K84U
	 r1bWzDDwWSx7b8B4XpFwYDHP4gd9Bu/EPdjnVd0K8uWSbP67ZUhBgXoAT38rtYJeJYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tlbHHxjo;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0BDF606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 08:31:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0BDF606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tlbHHxjo
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb85e07aadso7046825e9.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 00:31:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796373101; x=1796977901; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dGnsUdPlXCovpvvRAbUSKoMzaQrcy7ro8TwKTeumKD4=;
        b=tlbHHxjoeiFXT1D8F0FrpTJ8weXzHn0Qb6vrCKE3uFumm8wqvozki8JP9Mxkxue/+6
         iOYQhONV7hKqwOTnf1P9ALmf75FdpU2GqN+a4Y2USD7YRuluEu6itmU8llwlVFsRa1bK
         zzu8hnBjzBv9XTYxr5vf6l5rgL10uxVnMePtXVYegJj5C2URnfvmybAOhYpc7iXynwW+
         it9r7I+F4jgarakS59globFe5TB/lsquiqQKw4xs5XXZH6Z2iC3IRCDQGIdgsKde8mJp
         tNiAfJpN4Swfs3u3VqGEmBotFkIf5FGaFVvIROiYk87YHo+0Ky9HYfFDQjs5eN6fkBjA
         Wmzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796373101; x=1796977901;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dGnsUdPlXCovpvvRAbUSKoMzaQrcy7ro8TwKTeumKD4=;
        b=c/BkTGawxb4553upWnZ4gnQxZVPGZt1HmprAJ9YvyYOn6V8DunHspXDn6S7RZmtqTc
         ye3tKbyBj+SpNkSHwp6Eh1zWn+zUgMOa0d5sWqah7VReW6Gmpt+/3U88/qoL8Wes6UGG
         tR5/Q1L3HdxvfMMkNwv/ABGRbfOrt7gmBIBV+x7j9wT/Tr8ABubJfi1PUIclgmcOGeZU
         6hqKovLBpBN7T48HmowOHMuFpwbaUx7u3PbDvf2Cn7q+PSwqZigorOLFwX9aRqyBLhRQ
         3/aPB5GXIp3srT/seCGVyvaNF2xaFuwdRCv7DzzZgoq1Fmy0jH2X817hfy74Jk7llEL5
         6bPw==
X-Forwarded-Encrypted: i=1; AL+hErH+r+q/tTqE1zk/3Y8VddoDRwspcAOoNtcYKAYuD9xFH2c8TW5w6rS5A48ESUFKO3EQFQCYbaVxKUxefXw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+lbZVCjbWgbkwR869Ob7VIU4eqdLkH2ZnTR+D28QtdXKMn7UXc
	T3pPwGuYSenGoC8Cz8+8On8AeijwlgUBPSgoSNzEzFwCoEgBzJJGzbs=
X-Gm-Gg: AZFdTZe7tmHotG+kW+wcUaHAjYCn9HdOYfSc9yXILlfwJkrDm0dTFR9gnHraAoj+oE8
	ghscVwWeMOV0//jMCUxCWz+oIXhPzNw5LEOipm+xGopVfCIdmlwlr/+gHqGvQZmY1N6gFKgO95b
	YaXpFvvid8nVc4Vxdy9vxpoMNFYmBzxin6zFSD/Wxh89iSB/iBJYtN8BGeL1K9Fh3qeJ4EOPQeU
	cs0kq8yXVzckNA6nE9tSaItNOIfwIvRoOIxk3uxhusueUMxpx0ZsO5QoJ70Ji8qB4KUqFGkYjjS
	jK86/RoksFZU12sWTlkZxJTiHXTz9FxC3L4Rw69/G2X+Mua6gaiQFtbtOmefVXqM23B/p4Infav
	lGQJfZN+Vv1m8vwBuKuEhIkQdXA5bNRsa4dSVZzl0GT76jAmgG7w8x0PGru2t0OrPXbAUYd3WQ6
	jFcCRPIDWqId1Oe5Qepyz2haUZ2764ZCvx6DNteTsWz+wWCwvtmnsb+xhLaWZp77MIKoLyZTecC
	WhSd+OBtWQAh3m3tc5Ruq4p+bRQmsHxkaylwPiWitli3/zCgE1HWB4EkJxmoMu7weJTRsYedKMt
	xT+EhBbrnkqGL6ZmTgEzb9+Z2q+Ru1Wztd+3P9BLr7M/1cXv7slA0zJaltoCrEAqTKUsu9CQ1Xl
	BsIxGODh7WDT+KVXh
X-Received: by 2002:a05:600c:1d15:b0:49f:e772:6ddf with SMTP id 5b1f17b1804b1-4bbeb8cfb96mr22392825e9.32.1796373100770;
        Fri, 04 Dec 2026 00:31:40 -0800 (PST)
Received: from localhost.localdomain ([151.57.87.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00792c9sm144669115e9.3.2026.12.04.00.31.39
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 00:31:40 -0800 (PST)
From: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
To: Jonas Karlman <jonas@kwiboo.se>,
	Detlev Casanova <detlev.casanova@collabora.com>,
	Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Hans Verkuil <hverkuil@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5 2/3] media: rkvdec: fix clk reference leak on unbind
Date: Fri,  4 Dec 2026 09:31:21 +0100
Message-ID: <20261204083123.30740-3-pavone.lawyer@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204083123.30740-1-pavone.lawyer@gmail.com>
References: <20261204083123.30740-1-pavone.lawyer@gmail.com>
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

From: Jonas Karlman <jonas@kwiboo.se>

remove() calls pm_runtime_disable() before
pm_runtime_dont_use_autosuspend(), so the second call can never suspend
the device: it reaches rpm_idle(), which returns -EACCES once PM runtime
is disabled. The probe error path has had the two the other way round
since the driver was merged.

This shows up when the device is unbound while the 100ms autosuspend
window is still open, which is what an rmmod right after a decode does.
device_release_driver() calls pm_runtime_put_sync() before .remove(),
and rpm_idle() adds RPM_AUTO on its own, so that put only arms the
autosuspend timer. pm_runtime_disable() then cancels the timer, and
pm_runtime_reinit() relabels the device suspended without calling the
driver back. The clk_bulk reference taken by rkvdec_runtime_resume() is
never dropped, and a later probe does not reclaim it, so every such
unbind leaks one enable count.

Drop autosuspend first, so the callback still runs and drops the
reference rkvdec_runtime_resume() took.

The callback needs the driver data, which v4l2_device_unregister()
clears. The previous patch moved that call to the end of remove(), so
the callback can run here. Swapping the two PM calls without it oopses
whenever the device is still active at unbind.

Fixes: cd33c830448b ("media: rkvdec: Add the rkvdec driver")
Signed-off-by: Jonas Karlman <jonas@kwiboo.se>
[fsp: moved pm_runtime_disable() below iommu_domain_free() to fit the
 teardown split, wrote the commit message]
Signed-off-by: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
---
 drivers/media/platform/rockchip/rkvdec/rkvdec.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/media/platform/rockchip/rkvdec/rkvdec.c b/drivers/media/platform/rockchip/rkvdec/rkvdec.c
index 262ff6a407986..8a0967f6f6895 100644
--- a/drivers/media/platform/rockchip/rkvdec/rkvdec.c
+++ b/drivers/media/platform/rockchip/rkvdec/rkvdec.c
@@ -1903,12 +1903,12 @@ static void rkvdec_remove(struct platform_device *pdev)
 
 	rkvdec_v4l2_unregister(rkvdec);
 
-	pm_runtime_disable(&pdev->dev);
 	pm_runtime_dont_use_autosuspend(&pdev->dev);
 
 	if (rkvdec->empty_domain)
 		iommu_domain_free(rkvdec->empty_domain);
 
+	pm_runtime_disable(&pdev->dev);
 	rkvdec_v4l2_release(rkvdec);
 }
 
-- 
2.54.0

