Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797620563;
	b=5AjFyaGPjRCdkCCAbKsjDgKOAbqD0P2AjvYN0lQT5FVcgCoMsS5x/W6XOJ2cPRz4sKgX
	 cqIMqld6bE3niLD4OCGJcuS+Le/P9JuXvTZDD2hO9xyur/SFHLdG0hQ3PmqcyafezEe8o
	 LZfbeBngNvOujZWVtWkDMRCtlreNoGiZO7tIbkPfA5Py+iOGltvVdrr7CjN9wsiB4Mxel
	 6msOtrY7xwBHnZjgytM7DqN6IIelotNPlKwIIs20CHgnm+8r4Ahtxx+Qlfmm289wbFGg0
	 xWDucOgKzYVUgewd2WK3KtkCIFOuyMLgUTaOEnJZlCWp1QXqnM1yiHfRzxU35P4Z27Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797620563;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SCtiM3tH6bNC4ta/yj16oa6grJbvQGAmxawdAZiCcQU=;
	b=pXluuxPCjHxDFrecOH+UrPyTn7faVwpkcYQC3u1aVrhaAGO8EnHQHJINleKPHkvkdopA
	 vOaAN+ODaCERynbJbV9BSTKUFnoVOwgE5U/Ipq3k5f3Xk77RmfE61bxZTUKTRE7FS/GPT
	 WNLgfykrtIzOI6jJDLVTvP+XFI7skqBCEm/dupk4gaZcuZWpXBwraOWck8ZBHQj174/Cn
	 aEGxLsVQd9j9rki793MI3xFUeqor9AJyVYM/87ja7idlrRfh9J1Z8foKJpzq5nJb9Rbu8
	 X1/Kxwpckx6s3hrxq7wRWf1+9msgi4M60Z9Hzrlks/NyCW+72LxjkJBwDSkc0IvPoDQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZITyhr0s;
	arc=fail smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD791606A334;
	Fri, 18 Dec 2026 19:02:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZITyhr0s
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797620563;
	b=czm50LBxEkjUx3IU+hp7CI/YZM2nODIzeOyJDRsZ3/ZqbgV65nzz2syiBb55Wijyi8wI
	 Cz0R3kdxq9Cm31zDAG6BWQFyM3duxt/QtBZ4dv2PCGLbE6aCLsMyaBEuq9pZwUP3buIZY
	 aeqJNk1lQh9ZNWHOi54b1c4XOjCINTP9rwfgolMJIoTS8G4LRdXOb+SibbVq6mM8kQoT+
	 7Yi0sTdV2AdUO+PrMVZEtidhED5rPZEaxGHcv4Y+XF5ap6eRKDdE4dR2H/WdEJDVzcR//
	 et5yb1qYbnMHNbiLi/jSbIeGs3M2WTjJEjmmHZoHrsM0p28fbOTWFuXWgtusONzZwSA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797620563;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SCtiM3tH6bNC4ta/yj16oa6grJbvQGAmxawdAZiCcQU=;
	b=wiyYoyuBadoYEAM2KCATflYeMr+Wry7RD5c4kfCU78i/PFvrANef9s+oXPu0vY+002cA
	 RNG64IIrc0ohmZ9Jc3cVuBvqZr6WJhJRH9h8q49tzG4IpUxrtO1SgXoJECK+yexIimzAO
	 jVXTcEvYY/AGjy11/1TtFT8UwQZQDv3n/ExmAEDUiVoyUTihYMxdZ/r03tB1Ewam93qYW
	 oWF3c0aI8gt0F9uvZ9Tt7sNzCQTQhUwuK+r8XQi1+Zwr1jtIvQBNPyuCcfWMPRf5lE0b6
	 VxJRB+Wd4OuyNW58FU/qfMW1a8NykovXx3Btvz/sgF/IAq/v/bREfn9xNRIvpiUm1pw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0D9891F000DB;
	Fri, 18 Dec 2026 19:02:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797620563;
	bh=SCtiM3tH6bNC4ta/yj16oa6grJbvQGAmxawdAZiCcQU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ZITyhr0s6vuhIs+INoNuFkiXOPG5E7kMmU5Z0DHkjRVK0ChcybJJCAPi74H+Pr1My
	 hKCH06ixbvUzQPY7+24ZDUglKrQa23lQwRukXXNTR4tWjAyn7/zs/gfRcDL65Lqdyb
	 klLDVSClO93t5GTSDNppAyi33UgPE1dLTImINmNWOOadEWS6Qw0+Gtl98P8o6phE8z
	 uyUWVoh5PgqSBjpTB0q8NtPb6kdPrOUwoienXG1Sqog8vTYsE4+OsejtPARLTclVsd
	 rXEQeLHKNQgcgFpOvIkH9ktFxU/QfySkzYxxlU1LamhMp0+StKTcK9437+K8xUpvJ+
	 MjTzqDfQtA+Fw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8BAEA55487;
	Fri, 18 Dec 2026 19:02:42 +0000 (UTC)
From: Bryam Vargas via B4 Relay <devnull+hexlabsecurity.proton.me@kernel.org>
Date: Fri, 18 Dec 2026 14:02:42 -0500
Subject: [PATCH wireless 2/3] wifi: cfg80211: stop scheduled scans of every
 interface type on leave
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
Message-Id: <20261218-b4-disp-7d662483-v1-2-c7f5badeed9b@proton.me>
References: <20261218-b4-disp-7d662483-v1-0-c7f5badeed9b@proton.me>
In-Reply-To: <20261218-b4-disp-7d662483-v1-0-c7f5badeed9b@proton.me>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: Luciano Coelho <coelho@ti.com>, Eliad Peller <eliad@wizery.com>, 
 "John W. Linville" <linville@tuxdriver.com>, linux-wireless@vger.kernel.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797620561; l=2829;
 i=hexlabsecurity@proton.me; s=default; h=from:subject:message-id;
 bh=cj/SZbeZHXn8R05CS2WwPX7xGFFaDEE91Onu5QeJQLw=;
 b=/Zm7Fq4zlKkfA6B9fhYqY6K7qoOaZdFnm+ICgOa7OBfG2R5lNZCUQgv9d4P43aUr4JsRh/+nN
 EZD40Xyp0epBkkJVmUnRDRi1uBGOnq++Guj2B3qHoIruxto63j0/6hq
X-Developer-Key: i=hexlabsecurity@proton.me; a=ed25519;
 pk=xw1AhCtQdvuoQc+bOQIYy9o8G++cp4/VniI2G/tc3G8=
X-Endpoint-Received: by B4 Relay for hexlabsecurity@proton.me/default with
 auth_id=893
X-Original-From: Bryam Vargas <hexlabsecurity@proton.me>
Reply-To: hexlabsecurity@proton.me
Content-Transfer-Encoding: 7bit

From: Bryam Vargas <hexlabsecurity@proton.me>

cfg80211_leave_locked() stops scheduled scans only for stations and
P2P clients. A scheduled scan on any other interface type (AP, P2P GO,
mesh, IBSS, OCB) is still running when the interface is closed. At
NETDEV_DOWN, the WARN_ON in cfg80211_netdev_notifier_call() fires, and
the stop comes after the interface has left the driver. With mac80211,
that stop fails, and the request still points to the interface after
it is deleted.

Stop the interface's scheduled scans for every interface type, except
when only one link of an MLD leaves. The other callers of the leave
path now stop them too, as they already did for stations and P2P
clients: a type change, a regulatory leave, cfg80211_stop_iface() and
suspend without WoWLAN.

Fixes: 807f8a8c3004 ("cfg80211/nl80211: add support for scheduled scans")
Signed-off-by: Bryam Vargas <hexlabsecurity@proton.me>
---
The same model and kernel as 1/3. With this patch alone, the AP case in
1/3 has one stop at the close. The stop returns 0. There is no WARNING
and no report. A station whose stop fails still leaves mac80211's
pointer and cfg80211's request (KASAN as in 1/3): this patch does not
fix that case on its own.

A type change of an AP interface with a scheduled scan: mac80211
refuses it with -EBUSY, because mt7921u has no change_interface op. With
the series, the scan is stopped at the type change even though the
change fails. A later stop gets -ENOENT, with no report. Stations
already work this way. Without the series, the scan stays and the
later stop returns 0.
---
 net/wireless/core.c | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/net/wireless/core.c b/net/wireless/core.c
index 4e39db0c595c..2cd15881dd7d 100644
--- a/net/wireless/core.c
+++ b/net/wireless/core.c
@@ -1600,18 +1600,24 @@ void cfg80211_leave_locked(struct cfg80211_registered_device *rdev,
 	cfg80211_stop_radar_detection(wdev);
 	cfg80211_stop_background_radar_detection(wdev);
 
-	switch (wdev->iftype) {
-	case NL80211_IFTYPE_ADHOC:
-		cfg80211_leave_ibss(rdev, dev, true);
-		break;
-	case NL80211_IFTYPE_P2P_CLIENT:
-	case NL80211_IFTYPE_STATION:
+	/*
+	 * A scheduled scan can run on a netdev of any type. Stop it when the
+	 * interface stops operating, except when only one MLD link leaves.
+	 */
+	if (link_id < 0 || !wdev->valid_links) {
 		list_for_each_entry_safe(pos, tmp, &rdev->sched_scan_req_list,
 					 list) {
 			if (dev == pos->dev)
 				cfg80211_stop_sched_scan_req(rdev, pos, false);
 		}
+	}
 
+	switch (wdev->iftype) {
+	case NL80211_IFTYPE_ADHOC:
+		cfg80211_leave_ibss(rdev, dev, true);
+		break;
+	case NL80211_IFTYPE_P2P_CLIENT:
+	case NL80211_IFTYPE_STATION:
 #ifdef CONFIG_CFG80211_WEXT
 		kfree(wdev->wext.ie);
 		wdev->wext.ie = NULL;

-- 
2.56.1


