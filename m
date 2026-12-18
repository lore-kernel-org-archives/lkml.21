Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797574161;
	b=T0pNCW4ccDxQ8qZb5xXUBY48qbGSFIS8vxGVmOrGnWOI8bymv2F9Y/dHgGuW35ksIPf5
	 r6PRlrk0a25X3+oD3BypvkCHPNIhw6ZHAvKyKeqwP70sOjrWn5wEodDK2wgKnE8CyVC04
	 dNxp8UWqNR96DP0GMPpdjtU4mbFU7ebOhNlpZSaA3yvPiJQHmqJ7exi/k5gTcbbA6h+F2
	 Ub7VnDgX3VhgIJLTgK5AvS58lEedJrMuAFeeOQRsYpa6aU9LyxervxWlsjtd7PSTl2Jbe
	 wvM/8FgPbcfyR8NuU8UysEwODC8CN9O41VqLcuGvTqoOERbi3e/mvCh+HGwkPWF/SPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797574161;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CkdoPS9g0zew456NnMZHHSAmnLPVKX+53xh0s6tKuWA=;
	b=1HI2X2PDrys80ZNmS/ymmZmBstScwY+TCrb0pTRxbI6KrkqN1nRV65iL/LposxxKYf7m
	 6V1fXmWrkZlG4lQtOzs49CUSofTNq2jrnr/IOvllwglJNw7QYMmQXFlAhD6U10JNlhPKC
	 dbnS86dypfBAgs+eLj5ZV+1XkFLbGITlAxvPV9Rpop4qCkzPmCeMjhuXZDyK+mrwQ2CIy
	 WzRv5mWCe0qU7JcBh8A9OLNb4y0uPHL1lDKZj30Z1bEwp/MNqtJV6SoURVO8xV5OyOZWi
	 faCPGp3vW0hrYlIvsjZYX07rS4nJ8ZNMgm5lsOTsaEN8BQeh9j3xDqheeoTTmz/HFZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=klMifZcf;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5EE8606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 06:09:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5EE8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=klMifZcf
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-3874cf7625cso2187465eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 22:09:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797574160; x=1798178960; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CkdoPS9g0zew456NnMZHHSAmnLPVKX+53xh0s6tKuWA=;
        b=klMifZcfyxyYcGD7E/fyrM/DlbtsSTAkqhaShJzvOR1lY/g0+EX1TPMfssoxi+G3yA
         hENbZbUFR3dSHX6kG+uzx03r1akTewvciz7ftITuVztWHJ0sH9vsAhGQRVRNy+V74C1/
         OZE47Bh474NRCI+dTnS7Ti1yyAiar8hUJEnWs9IfUvw+82F+HggR+fZKERWX+YR9GXAv
         rcY4HP07Di9pMODFrUx2+vvD/hkSydR3qqC3RW14fiOWjOV8c+R3p8Z6ilhTKLNxE44d
         Str6LXC86MBrSAO3GfqroYRKwE4NfuuUSb2El6Z3LLdBs31qHz60uXMP+Gk1am3rhHTG
         N6/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797574160; x=1798178960;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CkdoPS9g0zew456NnMZHHSAmnLPVKX+53xh0s6tKuWA=;
        b=bcq5WskMZnc5PxL2UsLh55iqZ2CxLqOgPMpgUgkjtohP26vO+LvWu1/qAbb/Jq2LM7
         5+DNl2w/feBzHKaCAReZP00wlEPKxFikouPfvD8xsFUnaHlJ4dyiGedsBetPeBjWTW6s
         dyKF4Rynwass57sTgZhbKrR58Xp5E2eCdz5Uex6EBftmMvyilMYCQDejjQLV2FRlZP8Z
         K7LgSgEH//Dbv6SF1Tg4f+NCQC0SVJaJIZUdvyEd3rmjFHunc/GlCwcr4lnoRvdyDkOs
         dS+cIR+sntaCPx2SLGIH/NbWgi2RojtOvyVYvbzhSbwiEE2R2kcwpvZwQhTCosHXP0hE
         Bnhg==
X-Forwarded-Encrypted: i=1; AL+hErFEugLj/n3eWztK4wRYnb2EL2fVfTGGRdIz3M0z+2AQjCQpvq+8KJGetZ52kFneRey36K7ylP6tXbnF4MA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFj5vG+UeZlUpc6WkpsG2s6ReCj0iteoE1tLAPDN7Fq9R6am2DC
	QqCzCWXyaQyf/KVocS0vYV4Fel4ctwxk2dI7o94eZBF8dGhLY4UcOKCT
X-Gm-Gg: AZFdTZeZ/N5sf7cyApHv6zpB0qGgg7Gqix3cNSq6jetksUNDtsNp+7VgY6PQAvIGs6L
	LeW9/2Q6mfGXxv2+HhUi9QR4jf5BHDrVJWgRf6WarzDWWfNhL2woQ0Ra/Zq5gV+Ae4uwPdLtXPj
	4h1i4qJmbvxv4mlG5eokeGEY1/uZqCCrzvWEVvc6pTnr/268URQ7U9ihNCB2Q6YIwnIuu1MWebv
	VlpSVx1z/hiQkRq4c9hDO52diqOV9LIzSAGDARd4xWu/jRw1212WmF4N3t2cPo3MOUnQriOTTAO
	dE8Y5+sTn+/4GySUHASWhcLWjYVBTD3f1orI9QBiWKvKDAYftoRE+16t0nHIL70JCWxqCtUAR/G
	CidvifbDSeaEtcnS/y2PsYlPnN8wMTghDQ14Js9/oyv6BxnUAQjwGpHvxG0pG9xs9afMwcdnVoX
	v302qun6xI5Lp5Baq+0QzmOLFstwIawhxTkpQ9pAbLSbnMs4KZss6QS7a/JHMAKZorwfBGj6Ls1
	uCSptpEP0V1mIcDi9O7XSlAwVaUC3cNNibc0jJAXD1m7uOsrSe6m1MA09ER39zFBlBKiv9ctans
	YwXmMEvHrg8Hrde9PfWw5vGldye7AWwP4Ssv6O0hiHinuJ1qBgEp/kAXjcd0QXUVIu+VJ70aKZ6
	Vh9Ov
X-Received: by 2002:a05:7300:a145:b0:387:4c40:b7a0 with SMTP id 5a478bee46e88-38a725b3710mr5270134eec.14.1797574159402;
        Thu, 17 Dec 2026 22:09:19 -0800 (PST)
Received: from [127.0.1.1] ([216.195.223.48])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419ffe03sm28980265eec.13.2026.12.17.22.09.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:09:18 -0800 (PST)
From: Yangxi Xiang <xyangxi5@gmail.com>
To: Jakub Kicinski <kuba@kernel.org>,
	Simon Horman <horms@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Paolo Abeni <pabeni@redhat.com>
Cc: oss-drivers@corigine.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Yangxi Xiang <xyangxi5@gmail.com>
Subject: [PATCH net] nfp: flower: fix qos_stats_work deadlock
Date: Fri, 18 Dec 2026 14:09:09 +0800
Message-Id: <20261218060909.55086-1-xyangxi5@gmail.com>
X-Mailer: git-send-email 2.34.1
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

nfp_flower_setup_meter_entry() holds fl_priv->meter_stats_lock while
nfp_flower_del_meter_entry() calls
cancel_delayed_work_sync(&priv->qos_stats_work). Since
update_stats_cache() acquires fl_priv->meter_stats_lock (via
nfp_flower_stats_meter_request_all()), this deadlocks if the work is
running during deletion.

Release meter_stats_lock before calling cancel_delayed_work_sync() (still
needed because update_stats_cache() unconditionally re-arms itself), then
re-arm qos_stats_work under meter_stats_lock if a concurrent addition
incremented qos_rate_limiters in the interim.

Fixes: 26ff98d7dd20 ("nfp: add hash table to store meter table")
Cc: stable@vger.kernel.org
Signed-off-by: Yangxi Xiang <xyangxi5@gmail.com>
---
 .../net/ethernet/netronome/nfp/flower/qos_conf.c   | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/netronome/nfp/flower/qos_conf.c b/drivers/net/ethernet/netronome/nfp/flower/qos_conf.c
index 111111111111..222222222222 100644
--- a/drivers/net/ethernet/netronome/nfp/flower/qos_conf.c
+++ b/drivers/net/ethernet/netronome/nfp/flower/qos_conf.c
@@ -599,7 +599,7 @@ nfp_flower_add_meter_entry(struct nfp_app *app, u32 meter_id)
 	return meter_entry;
 }
 
-static void nfp_flower_del_meter_entry(struct nfp_app *app, u32 meter_id)
+static bool nfp_flower_del_meter_entry(struct nfp_app *app, u32 meter_id)
 {
 	struct nfp_meter_entry *meter_entry = NULL;
 	struct nfp_flower_priv *priv = app->priv;
@@ -607,15 +607,14 @@ static void nfp_flower_del_meter_entry(struct nfp_app *app, u32 meter_id)
 	meter_entry = rhashtable_lookup_fast(&priv->meter_table, &meter_id,
 					     stats_meter_table_params);
 	if (!meter_entry)
-		return;
+		return false;
 
 	rhashtable_remove_fast(&priv->meter_table,
 			       &meter_entry->ht_node,
 			       stats_meter_table_params);
 	kfree(meter_entry);
 	priv->qos_rate_limiters--;
-	if (!priv->qos_rate_limiters)
-		cancel_delayed_work_sync(&priv->qos_stats_work);
+	return !priv->qos_rate_limiters;
 }
 
 int nfp_flower_setup_meter_entry(struct nfp_app *app,
@@ -625,13 +624,14 @@ int nfp_flower_setup_meter_entry(struct nfp_app *app,
 {
 	struct nfp_flower_priv *fl_priv = app->priv;
 	struct nfp_meter_entry *meter_entry = NULL;
+	bool cancel_stats = false;
 	int err = 0;
 
 	mutex_lock(&fl_priv->meter_stats_lock);
 
 	switch (op) {
 	case NFP_METER_DEL:
-		nfp_flower_del_meter_entry(app, meter_id);
+		cancel_stats = nfp_flower_del_meter_entry(app, meter_id);
 		goto exit_unlock;
 	case NFP_METER_ADD:
 		meter_entry = nfp_flower_add_meter_entry(app, meter_id);
@@ -658,6 +658,15 @@ int nfp_flower_setup_meter_entry(struct nfp_app *app,
 
 exit_unlock:
 	mutex_unlock(&fl_priv->meter_stats_lock);
+	if (cancel_stats) {
+		cancel_delayed_work_sync(&fl_priv->qos_stats_work);
+		mutex_lock(&fl_priv->meter_stats_lock);
+		if (fl_priv->qos_rate_limiters)
+			schedule_delayed_work(&fl_priv->qos_stats_work,
+					      NFP_FL_QOS_UPDATE);
+		mutex_unlock(&fl_priv->meter_stats_lock);
+	}
+
 	return err;
 }
 
-- 
2.34.1

