Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441160;
	b=ZI2Ah1oIBZx39MxJXgOFJKyiFKpcOztdAXsatFmlo8F1pqgH3es9EYOuut66QMVpPpDv
	 dlqIsv2e/1b5xCObxnv6cjAKaLdUtEX1wFGrP1dHcaf5x1F1cq5BzAhLVKyWiy+1C7L3k
	 zlu48PbWpdeu/EzpRnejpTuImrJRLZJKjdLEZqZ5/di4vfKxyQKx/KveUNC2hqXPrK9ov
	 XvUNoV7KSz/OyTPGqKpDwlQPRSez1jsiXJZxdP5GL4g1JO/fVTAAUoqtMetSVl2+3OtDR
	 KhkNl8C/Jl8PqJB/2/c2zH3UBxstn3DuZA/sPZpAiFKr9U0XTEa7oHDnxhxqB+xXhKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441160;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VoGjeDWdn8zMuhmW8GS71cZxUZCUi3pn4oosT2Lf8Qw=;
	b=stkcwh/AAEk8N4x3S1gBSzcu4CcbgLizB96IpMwZ7U2EzLe/7DccTbnqXXn0KAGr2tkB
	 P4o+7HHvsOIG9ziN6drXlZ9tokFCclhqDAM9U96iQFvbXTHLrPG+aBGj3frByBLhFUY1H
	 +4OJbVR9DQgmZLuAUsW+ex1/twojwCqwJFg2ZITa19E344zH0Ut9DBrTuXirBez28m7LW
	 s8Fyl/OCvpyx0wCpKKlmwlhnY7zOz5IZeZWg/lPNefG1ECm19wAxE1Wz4GCPAQmUUwpGa
	 4fJYMaWDDN8lp/EfXkri7QwY0BR5mg2pTwSRuC551DCYpnmpy991r+iD5CBLSLpM3ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=Mn8zIIWM;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1463660A262B
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 17:12:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1463660A262B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=Mn8zIIWM
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso19701305e9.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:12:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797441158; x=1798045958; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VoGjeDWdn8zMuhmW8GS71cZxUZCUi3pn4oosT2Lf8Qw=;
        b=Mn8zIIWMsrhsZDtZqFkNqqz9MprRYADmT7p9NkraTAYsUyNhdZpYpfRCYNHEZ44fjz
         PKZ35hWkCFgeGxkEChEjxEJj07WK2zXHwSTspXRTeV0U6wAj3zhradbqiYjQrtxFw9yj
         9AvgTqeOIcfpADCE5uqZzXek6nw9LkMJKYVNBahe61xOwpFOni0QEBoB5Bm+bkuyhBat
         8yHGG82kwTnMRD/lh0OgXD2yo1TXOiZD3WCx+PfRW5ouZb9GX2HZxSnaKaxFNrXAlDR6
         c1WyzxcfVsRAT4biQ4rpawYhNGp2VWQW9TNaH4CMGdp/tWV0b6fyxc7KQdbhy7HVOhI8
         4jQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797441158; x=1798045958;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VoGjeDWdn8zMuhmW8GS71cZxUZCUi3pn4oosT2Lf8Qw=;
        b=zZZocJPaSEQdY+AwOmLTUf74lSw4i2elZs3VmTCOTh3pslLYvIiB2u2VdeOL8bCBEs
         mFaBah+/q+5a1nXKzBS6V7sqrHTFUlQmRldUBHcnUibJBQr663W3vjo9v0vESnA8L7qc
         YQb3yTHZjVvSpr25md0iEC6VY71VN1DXOqLUW8iT2gR63AvAALeF6f+bza9qcOrfKS2a
         LutChW1am8dX/OaGDsgdhWl5KJ5a+P2khGZoFHUcCQjMf1NU1onDsyuk2VHnKl/3Vzu6
         sqtvli63/W5VyZJi+8DQLQj0K92nQLbXakv9dxIe1FT7rpZn/T+Sjrowv84NpbJwyhoJ
         B/Iw==
X-Forwarded-Encrypted: i=1; AL+hErHtYaY24zRY1jhxh4A5r2gi0G8OnETT0MRS+JSMw9Xl+cdgZINALZ+49uRcDhkP0uygvHvSrtGLycG1ins=@vger.kernel.org
X-Gm-Message-State: AB4q+uH8pvgquj90GIQSiVZYlTok3Qc8QD0eIEjXMOVoaXkYSyPQ4UFX
	pZyyRzbNJb3nKVX93+FMnS9GOZR/2DV2e6AZ4jAtWz0w77wWF2AohHmWX5btLnWImbQ=
X-Gm-Gg: AZFdTZfzJVkYVN+zW0MEhwqXgVgIehAkFjCQH6B7VhSdTmXIiN3zNMdFSr+Gc65I+LU
	zh6lDv92XlcJ5U+oITEL6Fp7vD4VE5Mu4mY7z/hPDIiX9qtuc0EvlOlqam3Qejn9ER2mBDdyAT8
	YoaNPtJ4LSWxVM3hu985TDcrgPAVlDaLFfeWoBCHbfpSkKAp3b2P5TGM9lABV7qpCT/LEtYgTf1
	QqlnBV3cf5Sq0s6KWS6MglQsvjtVOzkxt5256A98kS9izW7Ga1wf6hIjF9uImkBNudOGfRjVEoU
	2n6gEoQStCSFN9B02XlafC5fowTAqtsLg6xTMzZ3zHyi2UWsuRWAg2voGVLz0lQmwPlxFDlSF0q
	gpZZy2u2jM2alJlXnoDEMNdt/Ba0ZoAUIdD6SRKZ/h3mrV4gDbl3cWt1FiHa3ejcUEudOreX2pz
	cNc/WyntVO2iR+HyvAjCe28G8frNuhFlG1FvUUf2xqx4HEiqxwnnGTrcUqTlA1qO2/V7NDDVpmv
	O5AcMofAb7HSnPYbxNAd9wbUITyvtUGAbAp1OM9BpebgEiORSpgvcVSL4iEma2+jJwOozqSKCRr
	wZHcINsmGHKtivh7huc0wI5JId4F+Zr5IKcab0Xu1qyrjx+Mj4DJKNtN3i6f+Q4wzxRjRZWwp/W
	MQyxTepDeoKmZLcarhhDS8Ahn96txNgEckvk0qJaZZvSx7FzBwA==
X-Received: by 2002:a05:600c:4f0e:b0:4bd:8835:d13e with SMTP id 5b1f17b1804b1-4bd92d19196mr65688765e9.15.1797441158450;
        Wed, 16 Dec 2026 09:12:38 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfc1e6csm115803335e9.6.2026.12.16.09.12.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:12:38 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 06/16] ceph: drop a reply if its session was torn down meanwhile
Date: Wed, 16 Dec 2026 18:12:14 +0100
Message-ID: <20261216171224.1546604-7-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216171224.1546604-1-max.kellermann@ionos.com>
References: <20261216171224.1546604-1-max.kellermann@ionos.com>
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

handle_reply() releases mdsc->mutex after looking up the request and
takes s_mutex only later, before applying the reply.  If
ceph_mdsc_close_sessions() tears the session down in between, it has
already unregistered it, failed its requests and removed its caps,
and ceph_fill_trace() then adds caps to the dead session.  This
becomes likely once a fenced client stops waiting for the close
replies before the teardown, as replies may still be handled on other
connections then.

Check the registration again under s_mutex, which the teardown takes
after unregistering the session to remove its caps, and drop the
reply if the session is gone; since commit f812377be58c ("ceph:
reject mismatched parent dir and unlock new reply dir inodes"),
out_err releases a target inode that is still I_NEW.  Publish the
target inode only there, under mdsc->mutex: the teardown reads
req->r_target_inode under that lock, but handle_reply() used to set it
without any lock held.

Fixes: a68e564adcaa ("ceph: blocklist the kclient when receiving corrupted snap trace")
Cc: stable@vger.kernel.org # f812377be58c: ceph: reject mismatched parent dir and unlock new reply dir inodes
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 59ae0f4397e6..62be4288e109 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -4182,6 +4182,7 @@ static void handle_reply(struct ceph_mds_session *session, struct ceph_msg *msg)
 	struct ceph_mds_request *req;
 	struct ceph_mds_reply_head *head = msg->front.iov_base;
 	struct ceph_mds_reply_info_parsed *rinfo;  /* parsed reply info */
+	struct inode *target = NULL;
 	struct ceph_snap_realm *realm;
 	unsigned int nofs_flags;
 	struct dentry *lookup_dn;
@@ -4296,7 +4297,7 @@ static void handle_reply(struct ceph_mds_session *session, struct ceph_msg *msg)
 			mutex_lock(&session->s_mutex);
 			goto out_err;
 		}
-		req->r_target_inode = in;
+		target = in;
 		ceph_inode_set_subvolume(in, rinfo->targeti.subvolume_id);
 	}
 
@@ -4308,6 +4309,16 @@ static void handle_reply(struct ceph_mds_session *session, struct ceph_msg *msg)
 		goto out_err;
 	}
 
+	/* ceph_mdsc_close_sessions() may have torn the session down */
+	mutex_lock(&mdsc->mutex);
+	if (__verify_registered_session(mdsc, session) < 0)
+		err = -EIO;
+	/* the teardown reads it under mdsc->mutex */
+	req->r_target_inode = target;
+	mutex_unlock(&mdsc->mutex);
+	if (err < 0)
+		goto out_err;
+
 	/* snap trace */
 	realm = NULL;
 	if (rinfo->snapblob_len) {
-- 
2.53.0

