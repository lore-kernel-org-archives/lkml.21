Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596754;
	b=CHeBCo2NEk4CjV26gkIbyVDSIHnay8bsPY1uo0EfS0q2T5/Gbqrzu+z6+fP86GODrriB
	 qJb45a/zAv6jFZP3uA+FOJQzgiQWqbPKfnyb0zpQE2zxyff2kEslQTp0HorTtRQlDQo9r
	 MJwbQWOBwPPu7emNIObuhTYno3w81oWhx89n7IzjR8ERGxWk7Ujs/Kai5fHYNu6f7yo7s
	 RxV7HhgJN/WHDh1cegMABGp/4gFnY6LYQ90/qoTzOPgHCyHEp9V4qW9AHyByOkW/11MvC
	 tRfVEaHyE68RH4X7QlVeaNR6y6HN8x+CCCeQZL31ClhkPRpnEoaTa/U146kCVrXu5zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596754;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GP7tcqYKiNb4+s5cYnEaBPJM0A4XWSvvZ2tE3CFlZKE=;
	b=UCZ1cstD/M+1V82oznN78V0uJ2uW0nmyLnTIMRQ9HXOJAkAR82dNxi8UioTlDo5HHNYa
	 Du3hvaqor+2iXq8bR04q10VqEGMxdelAOCKYNKc7L1Nesk9L0s3ASubvYDsD3ObRyzPBf
	 RoGBK5pSL0KrArpcIGMASh76JC12P8ShZ3ngBMSvo+8eB9le0WVolT6H7BJmaiR9FrtoV
	 GnTXMwVdmMpe6IvtRk16Pt9SS8VocXDWvKqJg5mmT0ZjdgxY2KMlJN3q52JuJlbaW49pD
	 1Bf6qP+eyuif1vldRAwgpUnt3nhAMuP9xNC7ejaB+7IUlk1+7xXSx11Z2YYF6Kk+JJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=ATrTKNes;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4530606D531
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:25:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4530606D531
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=ATrTKNes
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bc3442ac14so11167365e9.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:25:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596752; x=1798201552; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GP7tcqYKiNb4+s5cYnEaBPJM0A4XWSvvZ2tE3CFlZKE=;
        b=ATrTKNesrPSN+fygzGGIcsEKzcH1ZCIQg6u4muZsD36nY9TwfErUCt50QqtVCyP/no
         TeLfeY4qnIlchiki3hst/PTEd1+bFDN3Wgq+8mQts33hXTmMHiLCEFiFi7jV78CFkONH
         NiHvxAYj9s1jufwvigSNMDHr3atL8q8v9Ac20/qhlGSgNUbwVVf+mVbMzsD7p8RLyY1z
         OKjJSMuGkEoTag07PE5QOi6bgBetO+3+rr+Psamw5JL98yWifxwWDqVwoih5WNNyEceF
         hjKy+p8Z/UiJOusQU7aHTKv9IpIoEeAWLw9vlGIQyLfmONIWGtfjZVsLz5Mg/vp5z5WR
         5/cA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596752; x=1798201552;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GP7tcqYKiNb4+s5cYnEaBPJM0A4XWSvvZ2tE3CFlZKE=;
        b=rVy0pwSO8ymgZqHKBWDYcR+qm54LBig9heNKEpveKecczrXHsR9HOVwDUDGGItwfwm
         oqLnSWMyHaA/ElQ9zz+RmRv3jUbfo0zivb4j6HBVVu53c8zMrgRtXHGmwREAaMV2WYFp
         2vIxINiEfm79pfDfVKl4hJzL+uYc9cYs8PGd1RvidqgWQp390kezShfs9+ZrQ2VYm+Vd
         beKSHK09hEuY0fqwcONwEzVfmdHiKwpULNw6BnrEIXO86l19i5ncMw13GE1B/7RBUv3f
         y/KuijNXhIQDvx527vWNUoRBgudDcWTR0J1x4/CCAfHtKXXdqPVOjNHkGzxvARhffAnn
         BIvg==
X-Forwarded-Encrypted: i=1; AL+hErFjJy7X2RFOeyodEvCSNkwgbV5kTMFGC8hIOblbhLNkMBCs7Vobqcur/Stbe/VOpWVKYvQ79ehCImgQCU4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFM47o1lwvvyc2j6g3K2zxlWlZT7AEbBTZEuCZ9Qozg++TbJVlo
	6E6mLMmQ2/sAaFdaGi/yW7v/xPKqs4qslXAEn6lYu4Upq9910eU8ZBmOGFTJ8qFrLpY=
X-Gm-Gg: AZFdTZe7vz4+vTVyxehDUx7wdRaLJUgjAHIMelN+QDH/qfRSWxi7bJ2ljGkYKsscb80
	v/1VnThfBxWNCHv9bHjLzsjfr+v5wuNu2hVvpwft8VCcmnb8NQ/Pxzkvi6SfjSkPMYHwdxT4SFz
	8OzLbC9NOzIEM/LS/tC6lkE36u9Kqx6hK6tgAZu5+mJ5hih1F8PRfEk+ibsAMbhtCP9xtpPABXf
	a0ZzYffDorJQJQGFpK/xIFjMweHzm2Dx9NH4oMAPmE0KmKsmSHuZyapUyjEgyue+Ozri03/NQjA
	/AnSPaTWmLnpLxgWvIgQn9HEj0QeBVahogE8mV60eHYhNo9AmO5Hwgv5KnM5fnSiW2ukxSMcVIg
	yD1dLO7sfiDfLa8EmabfuRPU/qEXSANGdJY5gGlJwAQExNXH/6BrHCP3b6Gs1Ha9qoaF2faaGFh
	VTcfilknOLf+BO//8GUIWFi69jtclheGM3cY00kCmAi2PyTCylPMvMefsC/F4Cn8a0bNQNSMm50
	Twav1j5lMPi409J6JhL1cy+QgZVyx8EZ2yk8swgOAM+B90BJkAKAxjTMd2yUp7ear6G6JEuQE2X
	81b3CcYXJNDCPo7L0u35fRpHZw8TwDqwGyohOrhEtD3nmzDhp/upHJsLvym/bE3KrNCb33b+stt
	BczPX9hNP2CNn6TP5nEHN4nuO2hxPS8vLPncvaotG58OBexLl9EQ=
X-Received: by 2002:a05:600c:3e12:b0:4bc:9068:fc5b with SMTP id 5b1f17b1804b1-4bda5f4fe9amr35614165e9.17.1797596752395;
        Fri, 18 Dec 2026 04:25:52 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:25:52 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 26/51] ceph: move the auth cap of a forwarded async create in a helper
Date: Fri, 18 Dec 2026 13:25:00 +0100
Message-ID: <20261218122526.3429257-27-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218122526.3429257-1-max.kellermann@ionos.com>
References: <20261218122526.3429257-1-max.kellermann@ionos.com>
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

Preparation for the next patch, which must skip this when there is no
inode yet; no functional change.

Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 69 ++++++++++++++++++++++++++------------------
 1 file changed, 41 insertions(+), 28 deletions(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 659b8232b71d..cbb3333cfa5e 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -3758,6 +3758,46 @@ static int __send_request(struct ceph_mds_session *session,
 	return err;
 }
 
+/*
+ * Move the auth cap of an async created inode to the session its
+ * create request was forwarded to.
+ */
+static void move_async_create_auth_cap(struct inode *inode,
+				       struct ceph_mds_session *session)
+{
+	struct ceph_client *cl = session->s_mdsc->fsc->client;
+	struct ceph_inode_info *ci = ceph_inode(inode);
+	int mds = session->s_mds;
+	struct ceph_cap *cap;
+
+	lockdep_assert_held(&session->s_mdsc->mutex);
+
+	spin_lock(&ci->i_ceph_lock);
+	cap = ci->i_auth_cap;
+	if (test_bit(CEPH_I_ASYNC_CREATE_BIT, &ci->i_ceph_flags) &&
+	    mds != cap->mds) {
+		doutc(cl, "session changed for auth cap %d -> %d\n",
+		      cap->session->s_mds, session->s_mds);
+
+		/* Remove the auth cap from old session */
+		spin_lock(&cap->session->s_cap_lock);
+		cap->session->s_nr_caps--;
+		list_del_init(&cap->session_caps);
+		spin_unlock(&cap->session->s_cap_lock);
+
+		/* Add the auth cap to the new session */
+		cap->mds = mds;
+		cap->session = session;
+		spin_lock(&session->s_cap_lock);
+		session->s_nr_caps++;
+		list_add_tail(&cap->session_caps, &session->s_caps);
+		spin_unlock(&session->s_cap_lock);
+
+		change_auth_cap_ses(ci, session);
+	}
+	spin_unlock(&ci->i_ceph_lock);
+}
+
 /*
  * send request, or put it on the appropriate wait list.
  */
@@ -3910,8 +3950,6 @@ static void __do_request(struct ceph_mds_client *mdsc,
 	 */
 	if (test_bit(CEPH_MDS_R_ASYNC, &req->r_req_flags) && req->r_num_fwd) {
 		struct ceph_dentry_info *di = ceph_dentry(req->r_dentry);
-		struct ceph_inode_info *ci;
-		struct ceph_cap *cap;
 
 		/*
 		 * The request maybe handled very fast and the new inode
@@ -3931,32 +3969,7 @@ static void __do_request(struct ceph_mds_client *mdsc,
 			}
 		}
 
-		ci = ceph_inode(d_inode(req->r_dentry));
-
-		spin_lock(&ci->i_ceph_lock);
-		cap = ci->i_auth_cap;
-		if (test_bit(CEPH_I_ASYNC_CREATE_BIT, &ci->i_ceph_flags) &&
-		    mds != cap->mds) {
-			doutc(cl, "session changed for auth cap %d -> %d\n",
-			      cap->session->s_mds, session->s_mds);
-
-			/* Remove the auth cap from old session */
-			spin_lock(&cap->session->s_cap_lock);
-			cap->session->s_nr_caps--;
-			list_del_init(&cap->session_caps);
-			spin_unlock(&cap->session->s_cap_lock);
-
-			/* Add the auth cap to the new session */
-			cap->mds = mds;
-			cap->session = session;
-			spin_lock(&session->s_cap_lock);
-			session->s_nr_caps++;
-			list_add_tail(&cap->session_caps, &session->s_caps);
-			spin_unlock(&session->s_cap_lock);
-
-			change_auth_cap_ses(ci, session);
-		}
-		spin_unlock(&ci->i_ceph_lock);
+		move_async_create_auth_cap(d_inode(req->r_dentry), session);
 	}
 
 	err = __send_request(session, req, false);
-- 
2.53.0

