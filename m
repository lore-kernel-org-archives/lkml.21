Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596742;
	b=RaNzjTQZESXRKmPZwJ/4KPTQWTiU9FLnbIiImk9x9ppyPu6ka1vza5fcJaMvwcLMZEuP
	 QzkNX7o2wE3xvAjmJacfSEk9uPheCgzyLJ9EE6aArbdBVB4V6g+4KK6WYQQnY+94KZxaD
	 HzkNP+DK+zzdvgyZZVKarad2rKIcnQXYRsfFH0P5P5y9NUQ+JntmrZvdr0NmDMp/rbmyn
	 onu1DU3Jyg02A0FVNyeeOAjkkJJ07MWxHB7w0vbkOcvYKL+Iu+I7SVX9iU/qF7EyvXw6N
	 2G+y/+z5neDikpuOJtsMWO3LmqK2ui4NtXbNKVetY0uKfL6jyWlgdy9+WQ9jYnnQrpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596742;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6zj8J98JcogSoF+TSySoJj/yKgtXcl6S3fl90dMVVuA=;
	b=2kYy9g/O8hGie46gug/upfkJyP0tkqU1RVB0MixUmryQVBqt6SH/7glethbt5ck0qcWm
	 a2fba9Ttih0AEEdX7bIIbErX/lmICyPt8q/H+mTF59SLjhkB4cDRs8rel7L9rXT597AKl
	 /8FFD+azrCHiJIigp9Y0R7R+YXH4nmGk/HUa5yDVt2/0l4RCSeYWj3+pAgh8xLdw/c+As
	 8/hP1FsxFox4xgO1ZfSjkV0k0TEhNlgmsBImfxdnNY+b9xSg1Z/wB19IFXjHui5RW3Seh
	 rOb186kHWn+zA4m1KINjgqbo/JkQYUxFmlrzyMfjiGlvJDIfDWSUxK8gGHZW/X682SA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=TCL4zp4f;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F35660A3828
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:25:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F35660A3828
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=TCL4zp4f
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4ed62c3bb67so445450f8f.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:25:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596741; x=1798201541; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6zj8J98JcogSoF+TSySoJj/yKgtXcl6S3fl90dMVVuA=;
        b=TCL4zp4fsHCtvGUV6kX47tadgtfe/mB+wF2kgWCX3FeenJRUk6/vOUzj2wpc282xRp
         kCxUQZobNqDidy6s6rMSxXxQuACuri+e31VC6zpXXJNdsMn6EvoNfXECmuSLyTXDoiMf
         azlclF5lYy/Pr3Q1e3M1QTFnTFpo9fAzubUcthiUPSCZH++/YhW6Sg/dBfs+doQjqTDC
         HmtmLWumB2a+Lk+NA+dKd8i2CLpZtBRayXgURTfhyh5zQhCUwV8IuHzIkwePYGoV/Fc5
         DXh7ExRtSiXKxpJDJif1Lzno/HbftxFVp1vgwsACcrqPH96qbotSeXPYk18Dudle2XYq
         ym0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596741; x=1798201541;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6zj8J98JcogSoF+TSySoJj/yKgtXcl6S3fl90dMVVuA=;
        b=fkNSpfXUUk0xXxwtRrGeYnhrqBgtUwL/DQnxRyBr8IFIYeyBWbt9euM0SkRslls6kb
         XFDcCJFAou77HSI6/Ia+vJcZ0+WOQLO/IIa0b0NmMbaMKGi6H98MfghYKn8YUX1A4BNk
         Mj/jv4CUj6qFVCqYqhH86pWftd+YG5aqDbL1dO/g3FG9QKG+ddovuu13Imk5qlvMq6A8
         m9yAbcq4qV94Qqw3h786BhapzZXS7dcxLyOXrIsVi11HAWQX2P/AU6x2nltNW6PtzsGY
         UIDeZxTdS7mp0A7XQ9dd4Xg4BINou74fa32MlRtavm7TG9NVBr21bEMy4cHJuNdUo35w
         J3tQ==
X-Forwarded-Encrypted: i=1; AL+hErHFurwdMYpCzbArw414Q1GJg7ciCaCKFsBbf4BEY+r/HGYC4ViKz9fIcNj+AbzRe/gZsnojcytJa5/OHS0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGGvsG04Nb4NI1+6lcLPR0P4IqxkoVUIwk1ijU/S2H0pmFyqUWf
	OQ7nXdwVS4kSebz/tUL4ofqRC9bvfMsK4ArSFgaA5MEID5O5GOuhGWAg16ACoWM02rY=
X-Gm-Gg: AZFdTZeoMvVFW+LgQklfH7F2RuQMuUuX0CSRWdJ7t7UjuV/Ukt13azt2gCYcERoa3Lj
	S7pKKcpuHzY1dcHXKGtHErF2ISnFk84AUFHKQGouyl7IJ7NaXIOaG1YXxyXETwdLgsK5nOyqgef
	hseTH2wbCgvchMVIp5l5L3g7QduPSmIjcR8teNElkPAtcGvNn/sk7EABwFGS15VWt4nU61thjfn
	CEROd8e4l26QmczyxFixL/FvK/uKZPbPWfp+O+5omOY9igC0HWd9GUk8WpI9/rMMmE7bzHjr5l+
	4f7weBIbrNCNNscvdoXLAEHmwon63qMqVaGbMt2XR0Ff+m+HXpoj1daF4+AaX3hGA++WpB9AxB8
	S7q2P50AxkWS6Q5lHgfJXgAYgl+5jQYYeN6zyk0iepM2qhuX6FPlCL/2TUTggRoZPmPShAO1bgF
	YQ8kdx5aJlmgJNrZdQiR0pegTeqC33CrbSa4vStrj3dUHSSb5cYLhoVx+6ew7VGnP+rcPIoGkog
	hGI5FzDIzlv6S1eogZgqgZargHIP1fjqTxxFMq4tffqKs1fZxyittOCLfVVT7uwvHV6fh8AafGT
	MWRf0LwSgL/qnZn7e19dNxCHQZfqT0jyQsXto+rjW/BUyCQeAZ9+eWaggpU6qhugmKWb7hYfc5o
	BFWSHy/7pxg0xGp/hgKJtUVbokZNOIWvkQZvX5KFFcuTIPX9LfIGTLlvzvflQTmHReNbQz08P
X-Received: by 2002:a05:600c:a0b:b0:4bc:19d3:778a with SMTP id 5b1f17b1804b1-4bd9dee88c5mr88831195e9.0.1797596740604;
        Fri, 18 Dec 2026 04:25:40 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:25:40 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 10/51] ceph: don't look up a new r_parent with ceph_get_inode()
Date: Fri, 18 Dec 2026 13:24:44 +0100
Message-ID: <20261218122526.3429257-11-max.kellermann@ionos.com>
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

If r_parent became stale, create_request_message() replaces it by
looking up the base inode of the encoded path with ceph_get_inode(),
while holding mdsc->mutex.  The inode number is not pinned, so
ceph_get_inode() may create a new inode, which is returned I_NEW and
never unlocked; releasing the request later does the final iput() of
an I_NEW inode.  Or it waits for an I_NEW inode that another thread is
instantiating, which may need mdsc->mutex to finish.

Take a reference on the current parent inode of r_dentry instead, if
it is the base of the path.  It is instantiated, and igrab() under RCU
fails if it is being evicted.

Fixes: 15f519e9f883 ("ceph: fix race condition validating r_parent before applying state")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index c0fb13250ab3..1e8d8a8c7afb 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -3316,8 +3316,18 @@ static struct ceph_msg *create_request_message(struct ceph_mds_session *session,
 	if (!parent_locked && req->r_parent && path_info1.vino.ino &&
 	    ceph_ino(req->r_parent) != path_info1.vino.ino) {
 		struct inode *old_parent = req->r_parent;
-		struct inode *correct_dir = ceph_get_inode(mdsc->fsc->sb, path_info1.vino, NULL);
-		if (!IS_ERR(correct_dir)) {
+		struct inode *correct_dir = NULL;
+
+		/* no ceph_get_inode(), it may wait for I_NEW or create one */
+		rcu_read_lock();
+		if (req->r_dentry)
+			correct_dir = d_inode_rcu(READ_ONCE(req->r_dentry->d_parent));
+		if (correct_dir && ceph_ino_compare(correct_dir, &path_info1.vino))
+			correct_dir = igrab(correct_dir);
+		else
+			correct_dir = NULL;
+		rcu_read_unlock();
+		if (correct_dir) {
 			WARN_ONCE(1, "ceph: r_parent mismatch (had %llx wanted %llx) - updating\n",
 			          ceph_ino(old_parent), path_info1.vino.ino);
 			/*
-- 
2.53.0

