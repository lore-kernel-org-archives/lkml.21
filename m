Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596738;
	b=eshYw5Dk0AGQWWpw09LydgCYfpktvC5c9OBZln41+YccguPSG9Ia7UE8lBL63tUTzrch
	 TW+pQYzJvoCeWVgXYLHWRASwndWk7oblaQFqCHnNFYU6iO0P4s+/eUM9HVxY79o/zADSl
	 dScO85idN5ohXo3F6IBq1LmAsPuVViVJt5OVMkPAjEq6JtNj4oFTL+l77CcDB16KaiH1u
	 tNpXPOnqQDAge6dp66XVd2fFeAnt4u/8Msb1G5SJp0NXF/es8vHx90WA9tbp/CNMRtpHS
	 mjxlkDGa1Fk20Gh0oCoqC4mGYsCgDOu5+Iva/bJA04ptLb1L8w+u7P7mhY4e9uFqQzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596738;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=736XVVPlqjn0BmKyAz/mrwHOFHcW7dhKqlHNZvTPYRs=;
	b=0n111hY04q6Bx+obwGRKi4CPV5zIKHEqgYADeS0CTuL2ShKWrVOkDGHoBV7S4dGgzF3O
	 1xEBTjjGdYOfa9BJhvCUuHwfGaLg6r7mwlWLnQPF1GjZa0fO6dBht9xvMqy3eUjoVasz9
	 s0c4UOxjW7V8i81Ry2SzgMsLeX944sn78BE4g7nvPFhRfa41/mnXtZZnspZ8IE1s5jIRe
	 VuWCu65GR+FISw6oB86wB7iziUciDgccq+xvx8PSzxZmeeaBkE6LRe431RRA/A5VcG2+O
	 uZf6e0j85wXpQDy7RcX0uSe69hAkuxj17xC8fU58rHf1LTy2ka7yCIOLM4jGozXBXjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=Ql3+SC83;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B7D8606A699
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:25:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B7D8606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=Ql3+SC83
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso18019365e9.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:25:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596735; x=1798201535; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=736XVVPlqjn0BmKyAz/mrwHOFHcW7dhKqlHNZvTPYRs=;
        b=Ql3+SC83iWBcyY33YHlJsshBZWGFb5HzpIZGxStsHZ3SIdDYqN2qFQs848BI0yUlgc
         Ct6X9yKxQttoBsDlkgmIWtEJnyRWj5zK8U64uzEp7/dZUA25he8UpXNYLTnu+hoRSiL6
         n+33pdpwvdzpaEAByXclmLM+28Rzo/hq3FN1miWdkkGC2/MPnFCGxBYtlP3cCmPG1cCe
         ycNHqSYr67TPnmO7w0H4y7sECl/FFtKEiLyHauPamNbtotDWiAII6hxAthHi37QW1uhu
         KnSC1sH5ma1QTa0J59RtFP5N0iHHWP41c2XfLmOW0mXUWKP/audOKNMzQ/Y00gRcGDyD
         MmwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596735; x=1798201535;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=736XVVPlqjn0BmKyAz/mrwHOFHcW7dhKqlHNZvTPYRs=;
        b=2ofZM8e7M2KTguaTivqpbpURS8mR3+xUlV4VK6ew213ktdBRKJYs72NrUBYMIrBx7u
         d5a2YVBR03vWoEe7uNR0LdrK1vpaR3kwZEb+1r14ahorep4Tv/NnqUOT4BbqFF6Wo8Sk
         ogrQUWwDaL64lqgPiT82n430OF686NwL0UXEpU+FE7DPqwnf3SsK5ptbtx3WB4mTVpvW
         CVCSaPnHMQzSszwLxETELEe0sT1PfbpNMeMTM15DP2f0xAUkwolSMsKL27shQbmjj2iZ
         li026WC3qnklXOSf5gtGj/7udwASQfFs7nEUnipMm045uCPFX8C4JRh26j/afcXYZlFi
         J15w==
X-Forwarded-Encrypted: i=1; AL+hErGvPqcQH6XPdozOWmqE6jIMDVx7RxE/Kilc09Yb/Sm8IU47FXpgjZ5wxckGiRXx6rVrocLnlhIWmu08zz4=@vger.kernel.org
X-Gm-Message-State: AB4q+uERYcv9XAipG03IRWIZLXggMw+Ia1uElzjdZFBhfR+AB5ZucASf
	2iWPIZa0wIjXpmriHeRPMJplKVbgX4qjzwo636sgXtSCxxdMxMUpFGOPjZ/u8QfIT624dTI5Dpo
	oDSaBgsQ=
X-Gm-Gg: AZFdTZdEUen2Kcn7DZbQVTzlLsVc90FWzWSGwHJDyNCnMiqcK9IXKrJA+h9GQUVyu29
	tuPtgCSAj4AU4OdNxG8wr83o/Tv5xklQBGwEtv7AGozByf5uFvANpvJrIy34bLl/D+qwcTHzYPP
	RkBmEyzTy1QgvI7LrYdzE3FsZ51s4YXcGgwLUo/hFq59dBLqfbY6rAlaTxseGO1evcSlEddxN5H
	RlT9hLY/lzWG6qT6wM+wo5pzeFWL+JvvZmstOmNzAbw7RQZUc2U3f6og+CSAvneaJAUcSmhZrlS
	sVvOk5oeSj2AIp33IFqowp52x/Ugp70gHKHLCjfiEt2IqFfstVKXOGp4jGKFyuRIZY/I2MKBHEY
	D/P/o488p8igz2hh7FzO4oS5oULtJUjA4d6sAY66in6jsFVCXQE9zKItBwfpq4xVzhwxvvxA4Ar
	ChD/8IGMoMn7iKK6vSAiDLC3HQDRBs968+dkCxw8TerY7IABkM4FgIktZHvGN3RfGHNuIuZEtUf
	ZGkQ5rAIJj5mHEoARe6+NJ1Rx1p25uIGWt4JWhpq0fxcRcfAeKsg92T4TFqPK5ny7qvsF/ztA3O
	10IlBpUgKCpQzbIluWFO6D0gpbqFeodmqZ01dot3js1+2SkXjewgzmkz8pY1OAMt0gRWfPoGRcN
	EE7sUFRSdpYmsMmNCBmnuZhnQBeWHenBNPDVixxJc8D+ZyPMNZB8=
X-Received: by 2002:a05:600c:3494:b0:4bb:efbd:20fb with SMTP id 5b1f17b1804b1-4bda5f72c23mr32135365e9.32.1797596735559;
        Fri, 18 Dec 2026 04:25:35 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:25:35 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 03/51] ceph: don't take the root inode away from the mount request
Date: Fri, 18 Dec 2026 13:24:37 +0100
Message-ID: <20261218122526.3429257-4-max.kellermann@ionos.com>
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

open_root_dentry() takes the root inode from the GETATTR request by
clearing req->r_target_inode.  If the MDS sent an unsafe reply, the
request is still registered and linked on the inode's i_unsafe_iops.
When it is unregistered later, __unregister_request() finds
r_target_inode NULL and skips the unlink, leaving the request on the
list after it is freed.

Take a new reference instead.

Fixes: 68cd5b4b7612 ("ceph: make fsync() wait unsafe requests that created/modified inode")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/super.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/fs/ceph/super.c b/fs/ceph/super.c
index 1d6400b5fb30..d6fd7a241491 100644
--- a/fs/ceph/super.c
+++ b/fs/ceph/super.c
@@ -1157,7 +1157,10 @@ static struct dentry *open_root_dentry(struct ceph_fs_client *fsc,
 	err = ceph_mdsc_do_request(mdsc, NULL, req);
 	if (err == 0) {
 		struct inode *inode = req->r_target_inode;
-		req->r_target_inode = NULL;
+
+		/* still linked on its i_unsafe_iops after an unsafe reply */
+		if (inode)
+			ihold(inode);
 		doutc(cl, "success\n");
 		root = d_make_root(inode);
 		if (!root) {
-- 
2.53.0

