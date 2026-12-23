Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798014638;
	b=gLjTz7OBlDKWf6C8mKqCtFYOiW79dKLy8roq9iKrztFeg169xjD1VyBKceHi19e6auxS
	 porq2bSI/ZfNMHwKv/UeSJ0Eyz1WbI/4uTI4+VOCTqRTovFkhU4d0EKWcV8CxczGUAlzc
	 RR/XVlwm/Hp8ENDjY1+vVPO0rRMxdssJEL5tlPcoVpZ9t+qSUfBn73H6dxnwrBw4d994g
	 /jArkoWqg+25rN0Eu7NCZcCdLl5y6mdwQ0iSW7zAFPWOnrXKy9jQjblys4EU7e8QT1Bu7
	 4uPyZNqLBdEikKPNivjInpiEmYXFa5Uug4F67K3j8Ap2sn7y6LcndO+68kogiQRo+zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798014638;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5i4flXZFGPDdpPY2edorYDaSid1pALQ0YGs2+PFG7Zs=;
	b=EXTJw/X3JgrPO4AZVUJje33dMNXChA+6r+9nykqqImLyO+xxmzrzG5vbVwLxwGD/hix5
	 7dCyNs1jdAAAaPbn7uOUtUXVuseGFzBq80VDM+UyuTdbZG1MOTWFWGWSnvWZwGXswyQ85
	 wjChvoZOwT2ly4ZrMKeFsLTH/3MJ3PRWsTsO1A12melHLGPJf5MZnut0nIG1A8kzvFQWK
	 fy9RCnKedWQmgn1unXPTb2rqVGvut2R+Mw6bGfRcXez8qnC31CVy0Me6OqxrSpzyJmtrZ
	 7/yzK8GABkvexeAuw9+ky+x8cjTpLRBJ52Lb7NOI5xYQN21zAb8jHILg3m7XbnmMukg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=lznHzzlq;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED0B6606A685
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 08:30:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED0B6606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=lznHzzlq
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c521de65d01so242247066b.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 00:30:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798014636; x=1798619436; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5i4flXZFGPDdpPY2edorYDaSid1pALQ0YGs2+PFG7Zs=;
        b=lznHzzlqnnIkfqdH9C9NK/j56yplyhv50WuLLkoIX6F6oHZlo+4kxHx4RHPF6JhKn4
         6lP9CpOn2hA4a0rwCqeN1B39iwglV4GpLBCX3ogjTF0TFt+NwIsxqjIPLu7GWw7oKQuz
         nclRwSCa6SBGGqH9QJQuWBdFI8BizMkYCYqhhbSZcvI7hdJMXW8L4r91pA7rmUE9xE1S
         tB+HmUMDKZWCQOYjXqszG7np+JSGnWfGN/naEFGjGkOX79WwaBrYz5uJUo7Wxy89PQcA
         xrkeJSGcA625XH4ZDg4Ymg3kf44P4d/NFhO9tCht0+DWH4uzuAoQ/PH775U2xh4RVUkP
         X9xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798014636; x=1798619436;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5i4flXZFGPDdpPY2edorYDaSid1pALQ0YGs2+PFG7Zs=;
        b=CYu4Vx00ac3eKU9gH8vKanQ1Ycgif5OO70QuRFYWIINAHTnmb9uwDKpJ66DNBnSDLk
         BBdQjX8UNvLw8a1YvtFbl+0yoAcqA/qyoZA5tJJ9ggQZzK9yEb1/X3g56DlCE7RrMb4r
         VXGaR/EPVsyX3U0+CaNP3bPbRuoIsqH2CGEsVlV4JQUyvfQ2mXx8hHZp9GGvYg8o3SX7
         Qw5q96ALPQ5m0AZPnPJcqVp+NrMs8KUJ/YsRB5bhcg2eJSMfPp19TjaghlU+UwCih7rW
         ll/T7iRSObq5HeF/EhUo/bTGqRXDKsbhfMoyCNo+5U5QrY4phDy9ROgv/NkfiB/2ZnzA
         gkzw==
X-Forwarded-Encrypted: i=1; AL+hErFcdu71aDdlCNYzXP6o7qHF/qrGOjT62qxVO3oEZm1Y7ciDxZphlCu0bzKSxit1j21bLWFj7pJeMUh5Z5Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uFUFtHkL0osOkkoHPP2zitYC9JWyPDZiqXO3HvRi/yztCa54ml0
	CKfI6RgKLjovBxR3qEjVWXABX/Ah1TR3Oc346JTJStDwoPfVR1OnqF0Imv1ghfgyiw==
X-Gm-Gg: AZFdTZcaVAd6Y/8igzAuO4IEmAG9w+qiVcgmACJh/XfSqrNX+2eil6oTbqBQDKLvThD
	ZbXdPXhqstCS6qIAaQVgCgJo++jb1JArWDLfLNe8MXelX2MHAk29vz9ye6Bg0a0l6lSxdYP5ngE
	SrZ5u8on3Ra3uqmCHinlEqOz30IRRqGLsGYgNvybHrVGcsWz1DGYXjcAREB/+8ipp4jG18T9Auf
	5OjiCsHYFp77V2oy8cHkSh4sKbi3douiu84Cl4h55GAKno6gmOy46JFzXVtifGlKZe/1DxmNAje
	yASF/wvOmCMFb2a3HyxTF+psaxqcxT5a0bEKt0Nzswwl2TAbz449lgkfvfy0ENMsO4J9cOx8rgc
	PBRr8+BhJZS+wRoxSEr9FZWutAPYivLUXEolLbRkjRtlOJF+o+2uAypmgt1Xx1DWow3sQYiRmrb
	4FDTtPq3oSzd8owI5HsSuaukrHMgTnUJYlhATxu8vNCmvL8hVGvodiR+9DZBqCGCE6q3XSnOnTw
	UVkOUjqLFDb7UxXS9knMfCofUp5sWyx/uqf1n7eXpR01LB244U1RxNzJHAYnENvY8zAYoKjmN0I
	RMV3pGH7MerZVUb/a0eTKT2sveO6LGUcsjoklOyf+vmvcobd6DQXC2oTiqHj+Onc193QRdhV50v
	UEVTWsBnC07VwtgYWllBYFb8IFyJmB5D0TcAeDgmsbwJjq85y36pOYVoGsGzPgLyTYAZLvAFbpU
	h1t0z2AiIXHp076KTj1wcGvnD2/2q32O6yZ40Bx9GLx6BH+lgXpxy0t3br2/sBMUqNe/5LHgbLV
	OhxQf/q+E5jcEetINrwjElP7oCPb78q3y0hR94J4zOVCwA8bSv6nYlqEwy+rUht115QWzOY5Vgs
	65APEKuiRfh4ggqm3u3ppp8C6Y+tYTp4aA==
X-Received: by 2002:a17:907:9281:b0:c56:beaf:13d3 with SMTP id a640c23a62f3a-c59ea819959mr342063066b.22.1798014636352;
        Wed, 23 Dec 2026 00:30:36 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6376f3sm311144766b.64.2026.12.23.00.30.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:30:35 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Tamizh Chelvam Raja <tamizh.raja@oss.qualcomm.com>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Janusz Dziedzic <janusz.dziedzic@gmail.com>
Subject: [PATCH wireless-next 2/2] wifi: cfg80211: do not complete a background CAC after radar
Date: Wed, 23 Dec 2026 09:30:33 +0100
Message-ID: <2c7b389761a5b7c56d99bba9083078a39e566710.1798014513.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798014513.git.julius@bairaktaris.de>
References: <cover.1798014513.git.julius@bairaktaris.de>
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

background_cac_done_wk has to wait for the wiphy mutex. When radar is
reported in the meantime, cancel_delayed_work() no longer stops it: the
work sets the channel, which was just marked unavailable, to available
and tells userspace that the CAC is finished. An AP can then start on a
channel with radar.

An abort by the driver has the same problem, and when the interface goes
down the work finishes a CAC without an owner.

Return from the work when nobody owns the CAC or the abort work is
pending. The abort work runs next, both are on the same ordered
workqueue. mt7915 and mt7996 report radar without the wiphy mutex, so a
short window is left for them.

The abort work took from cancel_delayed_work() whether userspace already
knows about the radar. Remember the radar event instead.

Fixes: 1507b1531981 ("cfg80211: move offchan_cac_event to a dedicated work")
Fixes: 92fecd274455 ("wifi: cfg80211: fix background CAC")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 net/wireless/core.h |  2 ++
 net/wireless/mlme.c | 12 +++++++++++-
 2 files changed, 13 insertions(+), 1 deletion(-)

diff --git a/net/wireless/core.h b/net/wireless/core.h
index ef1a428d79245..76eadf6dfac97 100644
--- a/net/wireless/core.h
+++ b/net/wireless/core.h
@@ -112,6 +112,8 @@ struct cfg80211_registered_device {
 	struct cfg80211_chan_def background_radar_chandef;
 	struct delayed_work background_cac_done_wk;
 	struct work_struct background_cac_abort_wk;
+	/* radar ended the CAC, userspace has been told */
+	bool background_radar_hit;
 
 	/* netlink port which started critical protocol (0 means not started) */
 	u32 crit_proto_nlportid;
diff --git a/net/wireless/mlme.c b/net/wireless/mlme.c
index 4e347c7594fe9..33a52f7890139 100644
--- a/net/wireless/mlme.c
+++ b/net/wireless/mlme.c
@@ -1274,6 +1274,7 @@ void __cfg80211_radar_event(struct wiphy *wiphy,
 	cfg80211_set_dfs_state(wiphy, chandef, NL80211_DFS_UNAVAILABLE);
 
 	if (offchan) {
+		rdev->background_radar_hit = true;
 		cancel_delayed_work(&rdev->background_cac_done_wk);
 		queue_work(cfg80211_wq, &rdev->background_cac_abort_wk);
 	}
@@ -1359,7 +1360,8 @@ __cfg80211_background_cac_event(struct cfg80211_registered_device *rdev,
 		break;
 	case NL80211_RADAR_CAC_ABORTED:
 		cfg80211_set_cac_state(wiphy, chandef, false);
-		if (!cancel_delayed_work(&rdev->background_cac_done_wk))
+		cancel_delayed_work(&rdev->background_cac_done_wk);
+		if (rdev->background_radar_hit)
 			return;
 		break;
 	case NL80211_RADAR_CAC_STARTED:
@@ -1383,6 +1385,13 @@ void cfg80211_background_cac_done_wk(struct work_struct *work)
 
 	guard(wiphy)(&rdev->wiphy);
 
+	/* The CAC can end in another way while this work waits for the mutex.
+	 * The abort work runs after this one.
+	 */
+	if (!rdev->background_radar_wdev ||
+	    work_pending(&rdev->background_cac_abort_wk))
+		return;
+
 	rdev_set_radar_background(rdev, NULL);
 
 	__cfg80211_background_cac_event(rdev, rdev->background_radar_wdev,
@@ -1448,6 +1457,7 @@ cfg80211_start_background_radar_detection(struct cfg80211_registered_device *rde
 
 	rdev->background_radar_chandef = *chandef;
 	rdev->background_radar_wdev = wdev; /* Get offchain ownership */
+	rdev->background_radar_hit = false;
 
 	__cfg80211_background_cac_event(rdev, wdev, chandef,
 					NL80211_RADAR_CAC_STARTED);
-- 
2.53.0

