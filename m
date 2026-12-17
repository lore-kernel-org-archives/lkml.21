Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526817;
	b=BD+YShz0ijHaLgD/PBPoNtn5lVWTAnGk0cL6rx/+UosXbdKjUz8Sz02M32L1I0rcJvjd
	 ErEeJzw70uXSOxEIxKWIcgChknVSvzUIXma+ci9vEN8TJR6+QLdcgAz39+NHmYaEY2W7d
	 EImYXtXy/eOq9mhRV7WFz/iwis9FkJNL+Jp0Gn+0tYUsmfvJoGrVm7nYT5Zs7OuEbV95w
	 FbPUxmHF14X0TnEEKL+hM9CG0sMmtGg0LlRzXMrUsTDMK4is53PUdNSrZXRZVzOLVx4fT
	 uYB5YEYrWqHMCGUxPFxQMgxbngJdjaRulrqJjrK8rdiIWx/ZXGTmmd1/vGZjAa4BKtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526817;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FFdTIU8T6IOwPUe3wUxlwsPb2UYU7UNm7b5E+pAW1Qo=;
	b=R53MHkNntD1X5RlyaTdlCIZLDwW93br81BEX/QUioOOzIxQEl/Fx/3Dwaw+0+5HCKBRU
	 Yl3dxFpIZkxxvLZHQJ9+g60d3Mk6RInORp4jgsr/H7bzI6bVyKmgXwCDxxHJ2YXgxowTB
	 q0kiZzK5tfAq54EiQQjKkb0rj8iRwU0w2sZC415NH+PK740yuf7lEYidn4IJZqMfeRBcg
	 mNC19F3tiSudAbAPGZStn4M4KRPSQBDkHb/e/3QZ/FuqDUg0uhWmP4kldhH8f6kh5GZs0
	 Tx2+8Tt6sH6nlX0Y+l65aJca461Vw7DKNBzi9soUa1kBl8GKZckUuBH/3EbK73T9nRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=h7Td3YI3;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BFAB606CE52
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:00:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BFAB606CE52
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=h7Td3YI3
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso916046f8f.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:00:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526816; x=1798131616; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FFdTIU8T6IOwPUe3wUxlwsPb2UYU7UNm7b5E+pAW1Qo=;
        b=h7Td3YI30QYBwxGseWqAtoegYRGMxU+t8YIJ6VvFIdODE1p2LgUI3sPwxIqt3qdsdi
         u099seN8X4aO4Z1o98+oO61ndVYK8cLEzU2uV9cueXF3hCFRBRxGNEo8SfW2mjZckEk/
         Xe8ckSW5vdM2lysj/SMUQ5voX2ysGLsaM2lUdZuJ5cHSERIQIIjeYB5v7+w8XaNHUNvM
         L/zz0MYAOKtX0ijvQeHZEltj9S6JtXwHS7YhgUrFJwGdTkLjWIMr+40i1hTO4kgFR5El
         7eqgQEtlfuWyN3koS4vpOmcxhedR58TGDmJZGbzp9+pykqy/fymnLaafstlhRk9vLq+8
         Ih3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526816; x=1798131616;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FFdTIU8T6IOwPUe3wUxlwsPb2UYU7UNm7b5E+pAW1Qo=;
        b=IamFzdRba0/UPX5X+LTX+x1N/+45W3taC2np7XkswEBf7Y0YrLUWY/2tAUmnB/2A7h
         or5Hceq5/PHYtfstDJkBDtz8A3kHFI64XC4tI+aoGhogbcrHMvHdGWluboXag7qe3Xgx
         b5TTdYA3mfJOiZ5PgxDjibe0lkH4S07GKjmAjtp+PphLRDUJ/jDnfEK9KS5fcl1hUrZt
         XVpDwKELKQykzVqAjaen05vO4m9JpiNxIRuCjp9FvFv5Q8bhbG/M3qSvcsOKMGPklQWl
         1EgP/RlEuzAtiPBVNn3Yd5ZDpRX2YvVvuBPBHL3sHqbwhUKYvjmTQL0NoG702/TObg7V
         I15g==
X-Forwarded-Encrypted: i=1; AL+hErHacHyvcWxVVSzkKfl5SphC7jTuikTOxwLDCV+FCPiJSZnztdHqtOY9iI9nrfbGbHlhzpNj2FtdtzIz3aA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFDX8JOHMbaOsOLMyq1gIAG/lONuV52DopCYarWXI8gt/CfnECh
	WsM8qoNtYXVS2lmJnd6eRn6etoYtpJJp7GIBx4Q2iiipY/ADMdfOBHbyHaTZn6GIyJ8=
X-Gm-Gg: AZFdTZctPwQe153da0QQeCWG6Ycmsa5DLUZUqDyUrGRWWmreJnRyr1ae4KBOoKpDUVb
	xma8Zu4F4WbW4ugZe7jm9xBzXaeXnDhFHoylXK9XObb/3Zfk0l46FdXWJRaI+rPm4taXcTkUo2u
	qHVGhMFRp/ZI/ni9d/5+Afw8n9yLMCO9sRrpL4TW+2vk/UnCq6heKcmItK9/sinfTHUZuIImSJC
	dAAbNqKNUV8SHuSSqn6Wi5fy/C+9VpQ0Eg3lPMm2vPnQxlmNzEwgKbaoswjKM+5tVKHwOAtZ/9U
	sZOwSAuxLraRuWjH3nORsjfRx40AKNiqoImd+iggNsDCbyuuMvqhbLWFBGAfvF0bx4ggfYIoGa1
	cCUPA9S9lYYti8AO6GVOk0x0rD4LQI2xlq9RMMS64IMnQHo5ua15bU0QsRHiZ+X/Y5EUe397X7T
	gFd7Fa6/PMd4B+wxgbZ3G+2V9v+x/MvrztTTNZCOLMWTCNF04je4C0qjIrj71ahKKa68TkjBcq5
	a+kAPnXtzXjBZFlRZS7DMsCeQ2WkyKS1+4l9mTPiXnQDsUp9lEvO91VEwG1aTJKlvWDy3oMGcT9
	oDGhbGCuNdbnPRsdJOQ+WEWhYReA/yPZx/BxmWbKEQ/8DXP/A5SwVi162/UFdUDiQxAdbeIx0GU
	cC5HMLRTqDSYkGz3uAet2yYKHBzbBFHG4eStQZNqyDeFqa25AVpE=
X-Received: by 2002:a05:6000:4a1a:b0:4e3:212b:2031 with SMTP id ffacd0b85a97d-4eb83cae112mr8745813f8f.10.1797526815664;
        Thu, 17 Dec 2026 09:00:15 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:15 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 15/43] ceph: don't export caps when the client is fenced
Date: Thu, 17 Dec 2026 17:59:27 +0100
Message-ID: <20261217165956.2732454-16-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217165956.2732454-1-max.kellermann@ionos.com>
References: <20261217165956.2732454-1-max.kellermann@ionos.com>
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

handle_cap_export() looks up the export target session and only then
takes both session mutexes.  If the client gets fenced in between,
ceph_mdsc_close_sessions() may tear the target session down and remove
its caps, but the placeholder cap is added to it anyway, and the source
cap is removed.  The cap does not pin the session, which may be freed
while the cap still points to it.  If the client is already fenced,
opening the target session fails, which triggers a warning, and the
source cap is removed as well.

Give up if the client is fenced, both after taking the session mutexes
and if opening the target session fails: the teardown removes the caps.
Also give up after a forced unmount, which replaces
CEPH_MOUNT_FENCE_IO with CEPH_MOUNT_SHUTDOWN.

Fixes: a68e564adcaa ("ceph: blocklist the kclient when receiving corrupted snap trace")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/caps.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/fs/ceph/caps.c b/fs/ceph/caps.c
index 2302cef28c70..50d22b4f22ae 100644
--- a/fs/ceph/caps.c
+++ b/fs/ceph/caps.c
@@ -4476,6 +4476,17 @@ static bool handle_cap_trunc(struct inode *inode,
 	return queue_trunc;
 }
 
+/*
+ * The client is fenced or force unmounted: the teardown of the sessions
+ * removes all caps.
+ */
+static bool ceph_caps_torn_down(struct ceph_mds_client *mdsc)
+{
+	int state = READ_ONCE(mdsc->fsc->mount_state);
+
+	return state == CEPH_MOUNT_FENCE_IO || state == CEPH_MOUNT_SHUTDOWN;
+}
+
 /*
  * Handle EXPORT from MDS.  Cap is being migrated _from_ this mds to a
  * different one.  If we are the most recent migration we've seen (as
@@ -4592,7 +4603,15 @@ static void handle_cap_export(struct inode *inode, struct ceph_mds_caps *ex,
 			mutex_lock_nested(&session->s_mutex,
 					  SINGLE_DEPTH_NESTING);
 		}
+		if (ceph_caps_torn_down(mdsc)) {
+			mutex_unlock(&session->s_mutex);
+			mutex_unlock(&tsession->s_mutex);
+			ceph_put_mds_session(tsession);
+			return;
+		}
 		new_cap = ceph_get_cap(mdsc, NULL);
+	} else if (ceph_caps_torn_down(mdsc)) {
+		return;
 	} else {
 		WARN_ON(1);
 		tsession = NULL;
-- 
2.53.0

