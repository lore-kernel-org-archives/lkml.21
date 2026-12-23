Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798026611;
	b=MJ3k1toM77L0LD76m+GhWKUCWzjbrV1VCLPPGS4YyQOaEbAwpREuIt3Oyt6AfuLDgmnz
	 EpXxiBrgh/wdtTAzzzH+1tplinQ9TwblFMk509+pYW+qkeL9DhUBgPZc+N5gWhqfS/NK2
	 DZkBx4HcLJIi1v/HvKZ96U6T77TOkr49ggAAGmYWxWQIvL9XU124wjU4ElF/cbnLxK++j
	 8pkN+hNifdjA6zsMPhTDqLAoLbYhnINw4V6iz1vDVP5ItyH3voPddzJfMm7vXsvy/2O4P
	 PqeXJF5ZXVAMlI3M3nMLKuO+vVlIXPGCo5Pbb25qbyTWPmmpXMZCP7oF0sWTN4spaOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798026611;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ezY/2o/6yLV30J7Kvqnosm0nJDDcOCABhzXVKBA6osk=;
	b=YTN5XRPXUtPP91LlESkXeJ5cdtDfIILCdV8LbUcDqRRXc62IJotNoHOQN5Adn32Lp4TU
	 tLg4zowN5HyFX55mGFSbGsyNhty5Lb8D8eVIHSmm59+P/uAZW7KebLMoyhG54W9FtP3lm
	 eo+UobeUHDU8/l/sizpC70lXAR4dt4DaCpR705x6znk5vOESxXBoESeLjKZkuzwQeStXJ
	 mhYjJ5i3+jyDKzJu61hPvzR1/kXcqcx2nn8LmUPeT4zvWkbzSW+o00V4Ui5kdukO5ZJOk
	 dQsBu/4/K53Nog3vUEcEkF2oZAbqNNGXIuvXyuh1oytxrx02JUMQ1n0bNvyquhlRgeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=farTmnvL;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAD5D606A33F
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 11:50:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAD5D606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=farTmnvL
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4ef905a69b2so1082164f8f.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 03:50:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798026609; x=1798631409; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ezY/2o/6yLV30J7Kvqnosm0nJDDcOCABhzXVKBA6osk=;
        b=farTmnvLRPlC/CSjQW3hkIhpSh3/31cJ08TK/h5XdQOdepL8jzzfQxancy+W1ucK5J
         PzPM0M/dFGECckJJ8wf4fY7NH3heItwdoFoT1aakCewl3ky46H2JIu6eMvcLJE8VmD2x
         DOxf8ma3dYUJpy9kRlqZjFChXG5aL53JYirjhg4lxbcWK8vlJLfvf/Aaarxg5OMnTMTm
         tEOhFtUY2bxUprBhbKGkmVCCMcKJxpt41XssvVjAPLsHeG9kxTDk19h5+pgYrmS5MjRV
         714MhNkZPJRutzPhuRM+ZH/e2jdmJ94sWUfEHDy0jQuxldt2xuSp2s+RuI6gkzS74jtI
         jyuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798026609; x=1798631409;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ezY/2o/6yLV30J7Kvqnosm0nJDDcOCABhzXVKBA6osk=;
        b=E/po/n7naZf1KR3uwQVYTP/pwIuhjglaFg05J8DZcx/YnF+2K80PehjPNxmUeH1eIo
         W/3ifYhShiIAH101yX1+sknLxc4vibabdRTY7/C4Zmmp3nxHHxG8YFLrOiyTRJMTzR4T
         2vGcKo0rWTc4jbW+R7AdVSNMJSFvnrSGkmcOH3fAUOJ32zeRKc9D/S8+F6VGBkYWKzn4
         76jzgNuqL4LEkXPhzXOkz/+rzx1e9fAkcpB/w1TBL8O0FISfeDatI/JU9xlRdY72S0JL
         yuPFFYhXHaDNA9zKIWyySSbiWmI8hLGxKPJaM1lMu5awQnPccD9YWnhBP5KfL+EPhRQU
         2CUw==
X-Forwarded-Encrypted: i=1; AL+hErHF+cZSnLAlS58tQgnm3WAuAmGd1actGs8eA+vm6RGK5o2HBizADvaOBRiF9tNSittmE50tcyU53xdKvDY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHQPYs5m1+McDV7U5EWFSRRaCqKDOllC3iv1d+/d6kTTri64VPW
	gWbKY81JpNPyG0ocvajinoOtBfV89/hVIahw99e2ZbTypUHBR33qKl9s
X-Gm-Gg: AZFdTZdMbGTCHtVc21BynbgcGLmPCaZmIfmgOeKwDgWdT+U4+OhL4Gqsy4e+nVY1PSz
	CQ/c/LRIftV1w1n9pGAxLfdkz0HSYc9nDclDRhmTFoqym1ktMENg9O5BqIj1WM2stjqmjeBsDNj
	5R3NVZQGEoFGCWXx1dxXxs9SLzhwoCnR5tTI2axAkPgzdLYL+byxiVNKxK2JEHlPdGJ8sqeF308
	H6OH5x/Rs7LJJubt5C25wblzlcAn6MNatTAMDYP5lZUik0qVbfHQxYnw/4GoPU0HYoT1bEdNtKp
	R16H0xauUjKGPPLNUekzk0PxPio9+UQNsVB6nSUyKPLI7lZXiZny0pGQIxSEUwFpPISU2TEME5K
	60FGTFbmbfUtaSoyBBDS8zLsr6UGznWErW+yaa6spATNaNFVtB+eYKOpp5jXz5Y2RZk+yAR+YrH
	Dj5qJdNmPvknXYRbI8yLb5h6SKabQAGmXaXWHFskn2mZVr2c03BZnwmBxnhR8audOynOrCeCC2J
	3nIgbYv/yKWLU3gjZOpaz9iMOY2KHqhr3UU7rFzUZYGmJDY7ibYGo+qFfp9pjHPHc0tuiHhX042
	BB7r7EH/4qHLUl23HQLWZAYXcxt/nmdeAnQflHS/rqiRgHOkrlzkEZSldstL1kIPzi+19MCA0da
	1R0H3CLEWKyU372DRXT1Aqy3mOZ3BmzhdfF3SlJhJ
X-Received: by 2002:a5d:5f88:0:b0:4ea:70cc:fbdb with SMTP id ffacd0b85a97d-4effe8b891emr9772798f8f.52.1798026609162;
        Wed, 23 Dec 2026 03:50:09 -0800 (PST)
Received: from andrewsalko.domain.foss.kharkov.ua ([188.190.249.216])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff6109d84sm13500982f8f.48.2026.12.23.03.50.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 03:50:08 -0800 (PST)
From: Vladyslav Tymoshchuk <tvlad744@gmail.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Mingxuan Guo <gmx472@qq.com>,
	Paul Menzel <pmenzel@molgen.mpg.de>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Andrei Kuchynski <akuchynski@chromium.org>,
	Chia-Lin Kao <acelan.kao@canonical.com>,
	linux-pm@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] usb: typec: ucsi: Free the canceled partner tasks on unregister
Date: Wed, 23 Dec 2026 13:49:25 +0200
Message-ID: <fcab8cb90c8a6213339f1dcd52bb81e2eb134f73.1798025836.git.tvlad744@gmail.com>
X-Mailer: git-send-email 2.45.1.windows.1
In-Reply-To: <cover.1798025836.git.tvlad744@gmail.com>
References: <cover.1798025836.git.tvlad744@gmail.com>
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

ucsi_unregister_port() queues the delayed partner tasks again without a
delay, only for them to find that the partner is gone and free
themselves before destroy_workqueue() returns.

Free the canceled tasks directly. No functional change, but the teardown
no longer needs the workqueue to make progress, which it will not while
the system is suspended once the workqueue is freezable.

Cc: stable@vger.kernel.org # needed by the next patch
Signed-off-by: Vladyslav Tymoshchuk <tvlad744@gmail.com>
---
Applies on top of commit a57cb14de70a ("usb: typec: ucsi: Fix deadlock
between port unregistration and DP altmode work"), which is also tagged
for stable.

 drivers/usb/typec/ucsi/ucsi.c | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
index b76a528b4a45..2164bf854c3b 100644
--- a/drivers/usb/typec/ucsi/ucsi.c
+++ b/drivers/usb/typec/ucsi/ucsi.c
@@ -2037,19 +2037,18 @@ static int ucsi_register_port(struct ucsi *ucsi, struct ucsi_connector *con)
 
 static void ucsi_unregister_port(struct ucsi_connector *con)
 {
-	struct ucsi_work *uwork;
+	struct ucsi_work *uwork, *tmp;
 
 	if (con->wq) {
 		mutex_lock(&con->lock);
 		clear_bit(UCSI_CONSTAT_CONNECTED.offset, con->status);
 		ucsi_unregister_partner(con);
-		/*
-		 * queue delayed items immediately so they can execute
-		 * and free themselves before the wq is destroyed
-		 */
-		list_for_each_entry(uwork, &con->partner_tasks, node) {
-			if (cancel_delayed_work(&uwork->work))
-				queue_delayed_work(con->wq, &uwork->work, 0);
+		/* Tasks that are already running free themselves */
+		list_for_each_entry_safe(uwork, tmp, &con->partner_tasks, node) {
+			if (cancel_delayed_work(&uwork->work)) {
+				list_del(&uwork->node);
+				kfree(uwork);
+			}
 		}
 		mutex_unlock(&con->lock);
 
-- 
2.43.0

