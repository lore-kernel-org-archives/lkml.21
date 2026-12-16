Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441157;
	b=g6ctG/dEi0eb1ClzOwBgWYe1d8r4G7Q1CVlbo/rFWPqZuWUgTP9EXGeqLfAYAeLzPRT+
	 tv0iNgeHIjR7kW238h4K0tNM09e49oDZ+Os5LNpyTJU76j2YgBKtX0OEXrk1Y6WYGEVWs
	 6iePMj4xUbPSJUXuz2Uu25NDdImaxDMlyeW3sKFDAIhva1efshChHis4oTQ8odo6XlgmM
	 7FOfWGbMloR1RicXnCvJLwYXhlK0s4eosJEF5NrZKRM1kV++d6MfDN4dzcJgkwtxicHMB
	 XRHN87rrhaT7pcR2oKSv/rd0cUdyqnTz1rwkyh9mGixMtBncZ2Ijqcuy+4OpZ1THr7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441157;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Lqd9xsft61ELXgdoyTi3nZJ/K28kEUcQzsjSBkK1rpc=;
	b=xWdA6E6/+8lvc9fM67JCy78AoMbD8yT12ATdocw7bQxBRPeGMiDtW107nA1/a/C0FjQR
	 VLriovzXm21cC6gVE1/Ap0yJVyRExQCz4rx9H8dIeqF0k6126hiLLDXSrUXwYs1pupHUg
	 AFx/ePq7VcDp0q8Kax1H796BMCEP1kuhc3VfZ7rn74UIfYv5ZDiPSNpnzK4kcVHMMZNE4
	 eK2l5bkHvQn+1Cx9w0CoDcADDmqPETbsSgW6x1vIrmsLLO9HWAJH15g4VrrGmKXSdTfpM
	 lm30YSIb814oilJApiLYw0ctd/IfWjBWkYi4ateiUGzyfYQPhIcwkeTwILvyyOpunXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=YTvito7Z;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7681D606A33E
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 17:12:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7681D606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=YTvito7Z
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so2470205e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:12:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797441156; x=1798045956; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lqd9xsft61ELXgdoyTi3nZJ/K28kEUcQzsjSBkK1rpc=;
        b=YTvito7ZufM1dW0Vw7FeQYifHtp4yuUxLvfZzL2KUBcWPmFtl0DTKEvekK8KC1UcKc
         faI6Qr090hwSGwaf9BR00clf8+orCKBAbOtln891nojap9UkVrqf9WAu2clx9yPN8Op/
         thE0pwFt07gJB/nZRwjSBJYRXsEdo1TnJUDXPw2PWoA+LbOvg6u7f5NhWc2xXe/fLgZp
         j3/fnhRr9viforGv2/YwB/tZa1P/gXoEZpq9VEgsP0x8BFjOtdhg0FaoCDUuk2PIt77L
         pXHvEtDU+2wVNQdWjnLEz7l4AOtLwM5ChyZB6wYZlc7CuK79G54oYCmHRgVd7KBRNr8k
         fBKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797441156; x=1798045956;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Lqd9xsft61ELXgdoyTi3nZJ/K28kEUcQzsjSBkK1rpc=;
        b=0lgyx57s2vE7/Ov++AOxYby+YOpmlvmGsdy9cHndO8grLNFj8Tsw5Xud3jGNNhdJ+4
         eQuOrP8q5+NtoQTqq0Ac2Xh5cgE2NAHhiLiKkDBpjFpBkCBUDt4qcriG4UKZQn3UUg6e
         UAZI3R7/c7aLWmyoijJC+oaAvMUA8KvOwU3ian2ZwbpppUyN3ZYcv2IG33p6EhVGqRUk
         tq0NiGcUekVfLlHyNiV2ZjWTEfZNV4rJL0QfvrB2Dvb2wH5lUlD7qbIVjCnvHDbobvb5
         qPal9akcyRvqC+M8Qk5ZvpvPCHCT4h5ZP572qnMyqHjvyYcAPoiGOcp9N9lkH2CLATha
         yIDw==
X-Forwarded-Encrypted: i=1; AL+hErFY0Uc16XsEHpAmVS9kIH/eOHEG+BCyuMkMZiyKlWn/MRIPrrASKolOE3QKMKtU/zvNrOkqLnZ7WFp+Y0o=@vger.kernel.org
X-Gm-Message-State: AB4q+uHkxgWw9t1XV+er/sb6m7zyzSNCp8/TrPgMwH9u4RfX74dUtDPO
	fcQDUyVK7W7V0hKA4xKZtiDKLCdt1NguEXWwANsxxKrzdEawFkKCd1OsJIGUo3fFFYU=
X-Gm-Gg: AZFdTZcgD6Paxk9gOs4J5YoGBB4ONUICET6k2n38jFJnziufcpbuLoPBRp9KczDWRmO
	FHs1SnGPbmMshkGpAVttTI9qCSYI4kjhFiJT+fbcG0jCLwniPXQwSJJMIwT1phkqERVo/L/60It
	Kj5JC3c6cuDktbtPVpGwwjARP/ehwCKjxbwCbqVGQGTB2pHSeTc42fDkl0cWFl4OGzx5n82B3DY
	OdG7CJtBp9/fwyP5/DiFPV+nF7W1SXjZjnd+HJY34dWBypHVUkKxLAzWHzpzoZUUQ7VYyVsEQar
	cXZGmD9t/6O7Akpub5sAidwUpu3DQ/qYyLIORYC/DzKQBmmN38nAiRzS3MdAqgqIulPAK+j9oJF
	bobWNjmDfXDtPdGfGMqhiT6oVm9td5WIavberAq9oQWmyk5sFoVOs+mlsIzz28N6unO0lKn5vqo
	gPf8Pjd4dv4iHU7apfwvbdhazZPzJF7rw6GjvCZT9dLE2cyC/ymjJn7iLYX4xGJeXO2q6Ujvhod
	4RQ9dQA1qBPlbgVoVle7YdD8udD0Y49gIhnFMZxEQynNaiezwhFqidA2pPeo0WBb1pikwTON/75
	CuzRBdE6Ym+KeD68wNN6cFJOHKAYu1V8hhUKLLPcsYEDBn+OVAEnhry9B7O4eWU2juwCxWbNvR/
	aQWcFHzKuhys/J89yXgmV4Dk6XmEhrJwlWFJklS/W3pyeJm4LCQ==
X-Received: by 2002:a05:600c:6610:b0:4bc:6f51:e8cd with SMTP id 5b1f17b1804b1-4bd98fae8b9mr13597235e9.1.1797441155853;
        Wed, 16 Dec 2026 09:12:35 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfc1e6csm115803335e9.6.2026.12.16.09.12.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:12:35 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 02/16] ceph: don't link the unsafe target of an unregistered request
Date: Wed, 16 Dec 2026 18:12:10 +0100
Message-ID: <20261216171224.1546604-3-max.kellermann@ionos.com>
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

handle_reply() adds a request with an unsafe reply to the session's
s_unsafe list under mdsc->mutex, but links it to the target inode's
i_unsafe_iops only after filling the trace.  If the request is
unregistered in between, __unregister_request() has nothing to unlink
yet, and the request stays on i_unsafe_iops after it is freed.

Session cleanup can unregister an unsafe request after handle_reply()
has added it to s_unsafe but before it acquires s_mutex to fill the
trace.  This can happen during forced unmount or when an MDS rank is
removed, and a later patch also cleans up unsafe requests from
ceph_mdsc_close_sessions().

Check that the request is still on the session's unsafe list under
mdsc->mutex before linking it to the target inode.  With that, the
target item is only linked and unlinked under mdsc->mutex, so let
__unregister_request() check whether it is linked instead of looking
at r_target_inode, which handle_reply() may be clearing meanwhile,
e.g. when wait_requests() unregisters requests after an unmount
timeout.

Fixes: 68cd5b4b7612 ("ceph: make fsync() wait unsafe requests that created/modified inode")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index af41d9b2a813..c2c408ba41ea 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -1374,8 +1374,7 @@ static void __unregister_request(struct ceph_mds_client *mdsc,
 		list_del_init(&req->r_unsafe_dir_item);
 		spin_unlock(&ci->i_unsafe_lock);
 	}
-	if (req->r_target_inode &&
-	    test_bit(CEPH_MDS_R_GOT_UNSAFE, &req->r_req_flags)) {
+	if (!list_empty(&req->r_unsafe_target_item)) {
 		struct ceph_inode_info *ci = ceph_inode(req->r_target_inode);
 		spin_lock(&ci->i_unsafe_lock);
 		list_del_init(&req->r_unsafe_target_item);
@@ -4374,10 +4373,16 @@ static void handle_reply(struct ceph_mds_session *session, struct ceph_msg *msg)
 		    test_bit(CEPH_MDS_R_GOT_UNSAFE, &req->r_req_flags)) {
 			struct ceph_inode_info *ci =
 				ceph_inode(req->r_target_inode);
-			spin_lock(&ci->i_unsafe_lock);
-			list_add_tail(&req->r_unsafe_target_item,
-				      &ci->i_unsafe_iops);
-			spin_unlock(&ci->i_unsafe_lock);
+
+			/* not if it was unregistered meanwhile */
+			mutex_lock(&mdsc->mutex);
+			if (!list_empty(&req->r_unsafe_item)) {
+				spin_lock(&ci->i_unsafe_lock);
+				list_add_tail(&req->r_unsafe_target_item,
+					      &ci->i_unsafe_iops);
+				spin_unlock(&ci->i_unsafe_lock);
+			}
+			mutex_unlock(&mdsc->mutex);
 		}
 
 		ceph_unreserve_caps(mdsc, &req->r_caps_reservation);
-- 
2.53.0

