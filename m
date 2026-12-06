Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796525112;
	b=zitzpW14nMDsPII0usbHmgalVBE0TLYyWFWYQt3SyUry2IoOQCMRIGqczDqtL6KSsvuZ
	 YCuW4IxJ30kmV9XrvuiGqOHxlDKcmgg0po4W8HnqsAxh3ktku/hp6eXTiZM3YCLNrBvDk
	 0zTWr/5SiUY7UjqcM1/CjPWvH6Iwyk41fdpjpntetEjJhJbRkpl63UCtzHuyBMkbThB6T
	 3g+MREwJoXizr45m759d1ZMJ/IUTlinj+G+kCDaGaQ5ItGdxLJk3EZrptmaGGMeQggRs+
	 XgktjjxkXVPknwLDowwlzkHv0MexL+T8zfLRakhVhubNTmE3iUPJUVaTyi8CWE6YayA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796525112;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dCroW/SLGecJ01yXX4Yvte83cJhX7U6ZmyY7x+t8L4Q=;
	b=TJ6BM4AfcGcw6hRe5pNySACxX6kQz/mNjhw0qMMD2HAnQ2vS+Dsk4aovbqCYKogkmBvO
	 BLMa6fiQAnqIcdMc18etynDL9Idu5PymNy1ZYNfX4y/3PXLsLX8nn/NSzSyogfTrziZpr
	 EVjbzhoWdDanhanwriNBahN2gISeGywJIe+hbMX+sCClHjiOX2vezXY8dYPE+BvqesHH3
	 xfbI6bA8hJX7QpQHsoi0zdbNp7fV+CXauanQsu5VaadYkx78W4vV/7aEnNNBTPbQyUzWE
	 1BomPiZMu8jT4jcKsE34J8zk7QEoCcN+Vy3XPQvRZbdcU0D7CL0T0OmUMFfZGds44UQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W0qk1YQt;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DA0C606A6B3
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 02:45:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DA0C606A6B3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W0qk1YQt
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-3874cf36e63so3270301eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 18:45:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796525111; x=1797129911; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dCroW/SLGecJ01yXX4Yvte83cJhX7U6ZmyY7x+t8L4Q=;
        b=W0qk1YQtLUA6eNcCFIL5z4ZrTajEwDZbr7DnNLtk65YOM+VVxHjKZs6hgw7JyEFkDb
         HARc+ERKPnG/M2n+TSJapGrFTamp0L3Ac6lbmoDFTQe0fUx2L944VqiMNY7KrFGIpmEz
         KsyoudPARwedRMt8YCvMJjuxa0+gvJQe2SkJohIoKkHaAeQcqpMSbgXVtsLfhA/1yP0i
         bxWxvovPHK41ssvmLqLITGJRl1+ewao3BuhX+uDuH4GC4iq/xAmCOrCA07lTl0GB720t
         S2zi4/caAUcp8ZQgNJoSty63cOGLhtrVSjlSvUBdWqdGxeAtB/GtyIg6jtGje+QgZefB
         f3dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796525111; x=1797129911;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dCroW/SLGecJ01yXX4Yvte83cJhX7U6ZmyY7x+t8L4Q=;
        b=szj0MD2ZBbwXDDR3J/oDAs0gsMzh/X8rgRjnmKpFfBuZXgLjkYyIBQ13VQw2yD3Hx5
         cUn6y14TyM6AgnDvmfzpS5VoGwqbCyS7lPuVr6CpLvnzNK5MDtJw3Cqm5f3ArB7rlOnl
         ePCVWfL2su0f6xYlAFUpIBsXYTG4muWJa+kIdD96yRjcFNlibOv6IeXh3TH9VUAWZNVv
         pXcaU2UUU7s7Fr8R++EemAHvfZcs3jG4rQAI54I/N2fPMSeXg9/RpOIT22xvnT0qzUR0
         xqT6sDRh1ya3os/3nsbhu++AH7SYHNAD2SSVE1QlRwkaX+mkIfXIn1DX+Ynxfjd4+ybf
         zbpw==
X-Forwarded-Encrypted: i=1; AL+hErFPdO/jX5hYioLO0t5G12gqdHsolFIoHMdBkEEy2NdNVXx8yfhGYSyCrjw2GkjXFzb0l7FCuL6b797YTgI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFCFIsCb9LEfcfdqfOmWqFLkf0tdzrzOg7ds0W4uTMgkNDPgz2Y
	oTGE3KWfoUqk1QWnCFKd3xjt5jXayg6B7cIdew7/cjOUhFndmghM1X/w
X-Gm-Gg: AZFdTZfn0KiTOJb1cnrGZ9BdTEaZfxZm0IYIU8ML2bWjGbJpxFFfy0C6yHj8g+w9mph
	zEWpXwCotuxOLYM0zvwT2TuVmTsSj2/ZGjNZuXCRF/bDWt2KxymsvQzfCL6jDbYbaIYl+UaqUpS
	+VGWW4tyA8IgXvACnhalGhMIUHEKudaQ/a3fmow0uJJos9c8ssI1IpYZgHlc2rG6YOPcyvqir1O
	UbzyTrZG0O7MKFBOAhWYFwy9T+Ms6Q3Rilpb1Yt9QI3tEipkeHNljjEVyiEk6Fj36/JP0g5RH2l
	d+Kq8LFeQN3XqDNPWbUBWIpqBj+J/UO5a0s054aZjIKWUsZ0Tm8eaRw5v4JEkrWd6I9kq7js0/i
	xxskkmj3Wq36zQ4AK/x1puuIXjVa5GdxrUDU7YwUzKW+bcxBo0as4wftpI51v8o2VnNRFpq/NOk
	rLLoXrqfvKyJXhpbDdozA60d1YKYG0Ph0qUNLvOEUKJnYcBhi47VjghT6mHcpIM4n+T9nCQWpU+
	zQHl016gbur/W1tg0GYOPHo9p7MGzwCwSAdIDY77OUaH0Mt/Jd8leYsEdd7WtFFsAHi7EVBViqS
	SJX5skGpGulJ9T+f1psii3Aklgz9IDrxfrvQVEHhIBrdJQw1bi5iv0HZlWnawnulSsWt6kxJSB8
	w4qa6a3XaMxNX+gOpueJvJvNIyXM2MzlQFUH5OyP/hA2R0jXI/mw4o2SX1cny7BGMSCDBozUsmr
	LPrAfLoIn7N2oa5sm95qCjARQ=
X-Received: by 2002:a05:693c:63ce:b0:386:1920:ea0c with SMTP id 5a478bee46e88-387521b3e38mr5425762eec.37.1796525110724;
        Sat, 05 Dec 2026 18:45:10 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd23sm25637026eec.8.2026.12.05.18.45.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 18:45:10 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Bastien Nocera <hadess@hadess.net>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 03/12] usb: apple-mfi-fastcharge: Fix usb_control_msg() return check and timeout
Date: Sat,  5 Dec 2026 18:44:47 -0800
Message-ID: <4417a67b8917bdc41a552b5595ac5c4b1e7487cf.1796524906.git.rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796524906.git.rosenp@gmail.com>
References: <cover.1796524906.git.rosenp@gmail.com>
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

Fix the return value check from if (retval) to if (retval < 0), since
usb_control_msg() returns the number of bytes transferred on success
and a negative errno on failure.

Also use USB_CTRL_SET_TIMEOUT instead of USB_CTRL_GET_TIMEOUT since
this is a control OUT message.

Upgrade the error message from dev_dbg to dev_err, since this is a
real error path that should be visible.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/usb/misc/apple-mfi-fastcharge.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/usb/misc/apple-mfi-fastcharge.c b/drivers/usb/misc/apple-mfi-fastcharge.c
index 81138e9df9ad..9ec4bac60395 100644
--- a/drivers/usb/misc/apple-mfi-fastcharge.c
+++ b/drivers/usb/misc/apple-mfi-fastcharge.c
@@ -77,9 +77,9 @@ static int apple_mfi_fc_set_charge_type(struct mfi_device *mfi,
 				 request_type,
 				 current_ma, /* wValue, current offset */
 				 current_ma, /* wIndex, current offset */
-				 NULL, 0, USB_CTRL_GET_TIMEOUT);
-	if (retval) {
-		dev_dbg(&mfi->udev->dev, "retval = %d\n", retval);
+				 NULL, 0, USB_CTRL_SET_TIMEOUT);
+	if (retval < 0) {
+		dev_err(&mfi->udev->dev, "Failed to set charge type: %d\n", retval);
 		return retval;
 	}
 
-- 
2.56.1

