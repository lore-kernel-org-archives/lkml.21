Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526823;
	b=15yTYyzBoWbWUDGEbSvI3/1PgnJwnEGK2PRmTQda4nS1CllNBtIkHJ9jMYnz3KH3LHtK
	 AdLH0Eb6UI3/R0yzI6VsI3U4hwMZIj+taxet5yLiBuMuOWpPi5OFXJX46Bj5IGE8iPupA
	 xzooZ7MHa6lhMy3Onq/K9ikMe6JR3XxpiTDn/QW60yxTVotgtBNOpsgJHE4UT1q/8jybP
	 cfEVcwIbIXy172ULyGdrffKR7mKleEgiLki3lcLf3Ezm9elmlsCT/5A95Ow62aEZYcdgZ
	 9ufHykGTKCoWeuGZteDRmf2gojwVoTjC5XewJTQ+cRdRsFGEEROZ4UpvvQsgyYeLPaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526823;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=m9gZ1jf/F7ynAZhY2lNoRcL+RIzNjvGmojI9GICl844=;
	b=dx3KnqqGv8embGySELvNP+vIKRh0k4/hm3Ay6ZajvPq5H/0/4dRrL8w3nTDACz9WDq4I
	 Ny+5P/gF0PeZq1EKSFqwr+uPMuaO/0/WrCAp62593R8coI3vLEKi6QIC9Yu+83mT0RPFw
	 oqzQv2xUnigFVkQTn9lxBzhRB+2uRd3Nwtns01fvTY+Bs51jdgyfSAZMMzDmGWgKOrkX1
	 hGyUHjBU6bhCRO9k+fpl4s/Y9K1a+5NNeBCv6eDZ5IgwK3ZjtbIokK35HY/+15+ptZdgB
	 VMrPq2zgTECS+RlcCVtH7a6WnggxZ1hco89FRzrvtRMSlv6LxtpobAEiVISzHOAvQiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=aMfGcv1z;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5C7F606AFFF
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:00:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5C7F606AFFF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=aMfGcv1z
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4ec2f1f8ebcso620942f8f.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:00:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526821; x=1798131621; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m9gZ1jf/F7ynAZhY2lNoRcL+RIzNjvGmojI9GICl844=;
        b=aMfGcv1zel+7f9pgJA5vn3GzfR0FjZMOH4cNc7iDI3bYJHsr8O4UVH8HHH7hQp1T6S
         GwG2otxwK6cQcl9vYQoBqK+khH/KF+DYGgijkfh+LYTgNf4TYykCBCfXSAwgicyHf0iy
         5M0yKS4ki34iD92XiUtqB7MOQFpuimJo9cu2r8Q55j6GdTZFE7CcqRNZOmOzKTmkRQht
         J+BKL5yeDO7Rt4EjwaHByq3VP1GiyB9aLfUW91uQ06j1pjTR477Tz0DxlkwIOf3y4zY4
         yBxehWTNV5A6d6ywBoK4Xfo6vYh2Z8oKjqeM3SC0d5HxNwK2WV1SgI3tveYZH7V/xZQj
         f2zA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526821; x=1798131621;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=m9gZ1jf/F7ynAZhY2lNoRcL+RIzNjvGmojI9GICl844=;
        b=ZYhcOwupfOyCRUN9a0Jf5xNGA5W6mqN5ZpzkNiu82QWnycBjFXWogMoLWsjlTVFkI4
         6y1nBSa+13Rd14TPuM7c96C1HPM1Lst2cl7a4A9gqyt3kgFJqNWSyrqVu6meoZRBfTf2
         5clrgGQPlFn87hXbDB8mZXaca6thRUVq7tLygQe9Y4RbBHFn3a7Jl/WSbS0ly0yo8Ndz
         PIrsLxAHDGdFcQXctXf+lqb+cI/9r4byv9GKjLJpQhHetit6kaO367iWcB0VLrEbhwDG
         cv2hnCaO9//pQP7eECImOhe6rkGaVzN6GDXGtsR6m1K1mJ2J6iDw4MaoUyczFMSbbzxQ
         U7tQ==
X-Forwarded-Encrypted: i=1; AL+hErFE+g8UITtTEvJPtprnQxew3H1KndR22r9OnqnAofi7TAKyy0CJ5WZSAQshCXKFucRXV29dwQPfhbZI62s=@vger.kernel.org
X-Gm-Message-State: AB4q+uGmxipgUFmR2L4nUeRNWXXE1gjBnkBV4LRPSREn/+XqnRHX+5Iu
	b2mMW1yG90jUMo34omPZ4PruF7PQ8peCgReuCM3gta8/jd0nv3rFhdSqKFWWNy4W474=
X-Gm-Gg: AZFdTZdZTpqEK3Zn0RP0/DQ8b5Ysp5OknB0v6k/CFnGfL4RDiQxTrJgePJerzohiTa2
	7x7yTPMtwdhG6A4Bn53feSLARxUikOiQ9G5XhjLb3Dgu22trDYftS4YGe4StpV8MuZrDqyxX/bH
	xtUdzinKZw3O4zWE9uMok96dDTRRDvSzZosYDcNGB2fF/4CtpEjJZZb+TJetamXu+olCgTVaedE
	QElLqG82gZkpldB/09l4HOm7VVobErB0P9X57WLwL36iu2Uy/R3pFytpQEauH5z0oooLs/9yWgG
	xafeK1rUYIvGxpqUS7FlbjgUy6t4Cz8L+Y2Lvi+39taL+l4EVkBSV7rUGel2bm5PEsNSEvsj6rB
	LN7GfZRsu0vBVp8QIgfeXpOANpLJ3KLTGTtWAFZJXmoFN15dNT9Ka+qF7jpOsYRu17xW/okYe7o
	nDaPBMUPlV0ZaeK14qkVBv9xE3Lw0SRmXBTzO5zrrOaxvej0H1xiTMSCw/fMhffxCoG4N+9BsR6
	KR8wJ9JMr+m5jWZDXjFbqlYQ16p8CVQrWeQD0f1GnHABEb3YsYUFY8O9l+AcixpyuRZMGovxSML
	bWeKrQdHcgd81b9oxKi3TWEwxR366B5cmWh/CB7mu6HOtSACMtHyUI5ucBT3GATfsAvEkiwS/D1
	BOmB+2zDgwtTgxpPnlBuZooLMOiy/ev+N34m5+CLWvqPSOcurskI=
X-Received: by 2002:a05:6000:1843:b0:4eb:c019:5495 with SMTP id ffacd0b85a97d-4ec1d3c1b8bmr5405595f8f.35.1797526820931;
        Thu, 17 Dec 2026 09:00:20 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:20 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 20/43] ceph: move the auth cap of a forwarded async create in a helper
Date: Thu, 17 Dec 2026 17:59:32 +0100
Message-ID: <20261217165956.2732454-21-max.kellermann@ionos.com>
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

Preparation for the next patch, which must skip this when there is no
inode yet; no functional change.

Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 69 ++++++++++++++++++++++++++------------------
 1 file changed, 41 insertions(+), 28 deletions(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index e260baab60b9..b93de80c6e21 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -3751,6 +3751,46 @@ static int __send_request(struct ceph_mds_session *session,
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
@@ -3903,8 +3943,6 @@ static void __do_request(struct ceph_mds_client *mdsc,
 	 */
 	if (test_bit(CEPH_MDS_R_ASYNC, &req->r_req_flags) && req->r_num_fwd) {
 		struct ceph_dentry_info *di = ceph_dentry(req->r_dentry);
-		struct ceph_inode_info *ci;
-		struct ceph_cap *cap;
 
 		/*
 		 * The request maybe handled very fast and the new inode
@@ -3924,32 +3962,7 @@ static void __do_request(struct ceph_mds_client *mdsc,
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

