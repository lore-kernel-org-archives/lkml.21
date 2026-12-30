Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798635635;
	b=pJ/gCTcAoAxqKQfNHgBGg8Bf3c5qGuoaGuB0qhwb/h06CzusojALq9i4QpLsWNQ/QN3+
	 qnefMQTbGnAmWEiIQcPnnlTzsQIfzHqvF152om3d26KkfTy0JbRYwQPOdMXu37ILXkHlZ
	 Ps1GnSqFU/wu4jlbcd6+Dk29s5nEKfNNQUr74vsWlDBhr8Gr+KYun2EXE3zQkBopAYKiP
	 z1KfVPrdgn+MC0m6JlB1Z+o+anzTZKTKXVkFy5UW5bl3p2JrH79xDdTG7dAYrM1m8sbul
	 vIffwgY+6aQdSH5mKVGpOi5YguiocqL910QNSGs1KaY6HB39O8hxcp05Qx/VqoqpxSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798635635;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TaHRHPl/GScbBlaQAtw09BtMNfbyixkxqPQeNA8jrmw=;
	b=rYIqH0kFY1lZ5oUStJMIMlwThNxd8Prj5rGJpaNNOW2gLRqI+SVcBuShx8S7KVgN2w+O
	 3FylAHQ6dsg68/IreRE0XoU0Azu/nG+d9pqGDj+szCqNNZJGmakrJ8adqEyFIuC6D2DGz
	 fCesoaxwIPrUGhl2LET0C6g6R5zE8vAmpcWMf3GUQ14olV3wRp0/vd+DYszGTOUEyPyK3
	 gIPCOTg7TL1po/FWHGnjU8/3OwlBZzyFuR8ybi/vt5uHjH4pQP3L5Qmigry1OtWS/h8gj
	 /+hpyiUW/K2D23+JhLEnLdWQf43J4xwG9HIUYyQRU2IH3f6mKAj3VFSuRYi8tgcstxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AN9tmSHO;
	arc=none smtp.remote-ip=209.85.160.45
Received: from mail-oa1-f45.google.com (mail-oa1-f45.google.com [209.85.160.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 009BD606A683
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 13:00:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 009BD606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AN9tmSHO
Received: by mail-oa1-f45.google.com with SMTP id 586e51a60fabf-451a49abd8aso4056831fac.3
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 05:00:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798635634; x=1799240434; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TaHRHPl/GScbBlaQAtw09BtMNfbyixkxqPQeNA8jrmw=;
        b=AN9tmSHOGDVGs+/bzBOsvBbZ9GxO2l53aRffGdfUfEbt78uE3nNbMdAsngbJu2Oi6n
         XOqbsGnWWGiZyWwI850oKEvafUggzdU+OAlXmYSh1Q4TNSuFLC61/4aSIVhyUYGartvN
         xEUyRrfE4sXqHuhq7mz0cyqdwMILOviGre7ZxwJvQvwvUcB55wkktm2FKHVraUX3evX+
         g8btmiIgrmM5ITTyshRkwQg4Lhkavwaoed45LwQOtqjwtWw/wh0NpVEl2ARhvlXe799l
         9uuJOwmRQiQDe/VGGr+FycKU8Q+HZ76QLxbwAgxzELcR8b+HtWDHGkM2179R8VqUibVE
         KKQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798635634; x=1799240434;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TaHRHPl/GScbBlaQAtw09BtMNfbyixkxqPQeNA8jrmw=;
        b=xfdEUr6LVQxcv5HMUMbqr5nVISm4n0/HkIcyoau65yqEDFtXYCWnBICtcPg+Ws6PxQ
         c1hpr6kRE2LLghS85yIQUZWfuY7nE4L3+dheZ2//088b92/+UqH0xvsKTpF/ZFs20Qnh
         RqY4gcCiB5yCo5vEA1iZBjtCkxJONyRciSeiCNYYpj+0yZ4TtVM5n5v0WEf4M4dUQoOP
         on3X232/PFJmApRvhTxI0faJ6UBpdY2R+T+iGO+6Be3YtRM8X9y2hO30Kr+WoJY8ou5R
         cGpqg5+PgogeQ/yqZvgDLEaCiN7H6SOaIGBLDIsanyZ9oVQwhxh1ZX6u6GRYnv2LB9BK
         ZNQA==
X-Forwarded-Encrypted: i=1; AL+hErH0sX5BnUk2rDEFKZF47Uq767uv+6ctV/ZnqViuZyjV8gJi9QfxoDjQlFzaZyZ5PJENbBVKdL3hj6vKsBs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEqBkcyszyJPaCKpQor3DxkKrbbNCC5o4j1NiTCrHb3tD0WdYNq
	Q/KIevScFfkHkdx39CwScCrVvRbrSuoqLZRbuzQqwRgcDn+ilHX7wAuK
X-Gm-Gg: AZFdTZeiEvz4lRQoI9MRcPpyWXkXFNT0g9v9Furb54LCQMoqpTMeWeGF+JHwA9bvCn4
	XzTBTCOEM3JP/AsmiV3xr7e2u+YiFjmpACaSdGNaZWNpV1hjvBmKRb024TLuPiBYTPAGcKcUseL
	SAIhx1PklRd+6AFlkhSY9/Visg5FAuk5ogNlOvxBlZcLZ9j8c3jqIG9SzPVuf6F6kpRD3uDh1g7
	MhgSuS3Nb+NQ3J22UvhaLXDZ2BDaaVQ2D4yJ5g0KSDpbyDoVi38QyahYuOGaB/BzPvXBt1EqLhW
	26EV8DNUuD7ZQ3SIlo85z8pXS/2iHnJVdKru3pOywRx4yAdfn2lBSGZGCMs44LP0Jg3en1XYR5l
	jxCCyBAWDCr9F/XfwALw9fSpY17Xe2FOpBv1pqqszA847U/1zQL4E90O9S+8sbW7H/KlmNhG6Ew
	jJaFmta55SBbbxhcgA/Wmktcs0Pa3MRDAuFNBXkNrdhZqUPT4c58L0erUEQ/2TRcMeR9RLaw/6K
	43bh+vWCiQa1q96kqwVTmQiLcABxT+sSDLEEP5+EfMmxuA4144HN02ICYpJfMAl+yqLlFzGpdoh
	uni7Vkzh1LTaawao6PIzmONOIeU82nKb+jxnGGnJaABVKrUMqJMd9qqYGgvLC2FEb1arUswgRdz
	e9HJrtTaA9N2SmU1CJw==
X-Received: by 2002:a05:6808:2203:b0:580:45c3:124 with SMTP id 5614622812f47-5899b590af7mr23432077b6e.5.1798635633794;
        Wed, 30 Dec 2026 05:00:33 -0800 (PST)
Received: from archlinux.lan ([136.34.156.120])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-587ffecfdc8sm20389228b6e.16.2026.12.30.05.00.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 05:00:32 -0800 (PST)
From: Danish Khateeb <danishkhateeb03@gmail.com>
To: Paul Moore <paul@paul-moore.com>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	John Johansen <john.johansen@canonical.com>,
	Georgia Garcia <georgia.garcia@canonical.com>
Cc: =?UTF-8?q?Ondrej=20Mosn=C3=A1=C4=8Dek?= <omosnacek@gmail.com>,
	=?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>,
	Christian Brauner <brauner@kernel.org>,
	Serge Hallyn <serge@hallyn.com>,
	Bradley Morgan <bradley.morgan@linux.dev>,
	"Dr. David Alan Gilbert" <linux@treblig.org>,
	Adam Williamson <adamwill@fedoraproject.org>,
	selinux@vger.kernel.org,
	apparmor@lists.ubuntu.com,
	linux-security-module@vger.kernel.org,
	regressions@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Danish Khateeb <danishkhateeb03@gmail.com>
Subject: [PATCH v2 2/2] apparmor: don't check setfcap when creating a nested user namespace
Date: Wed, 30 Dec 2026 07:00:25 -0600
Message-ID: <20261230130025.11225-2-danishkhateeb03@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230130025.11225-1-danishkhateeb03@gmail.com>
References: <20261230130025.11225-1-danishkhateeb03@gmail.com>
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

Commit 2397c70f7645 ("userns: Let LSMs deny the CAP_SETFCAP snapshot for
mapping uid 0") also breaks AppArmor profiles that allow userns and
sys_admin, but not setfcap.

One of them is glycin.bwrap, which AppArmor ships for the bubblewrap
sandbox that GTK loads images in.  bwrap can't map uid 0 in its second
user namespace anymore, so loading an image fails, and nothing is logged
because the check isn't audited.

Skip it if the parent isn't the initial user namespace, like in SELinux.

Fixes: 2397c70f7645 ("userns: Let LSMs deny the CAP_SETFCAP snapshot for mapping uid 0")
Signed-off-by: Danish Khateeb <danishkhateeb03@gmail.com>
---

Notes:
    v2: Only skip the check if the parent isn't init_user_ns, see patch 1.
    
    Tested in a VM by loading an SVG with glycin 2.2.6 under the unmodified
    glycin.bwrap profile from AppArmor 5.0.2: it fails before and works after.
    I used bubblewrap 0.11.2 for this, because the profile doesn't allow
    0.13.1 to create /proc, with or without this patch.
    
    Root with a profile that allows userns but not setfcap can't map uid 0,
    like before this patch. With v1 it could.
    
    An LLM was used to help with this patch.

 security/apparmor/lsm.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/security/apparmor/lsm.c b/security/apparmor/lsm.c
index c5dab791b1a2..3567856e4a92 100644
--- a/security/apparmor/lsm.c
+++ b/security/apparmor/lsm.c
@@ -202,6 +202,10 @@ static int apparmor_capable(const struct cred *cred, struct user_namespace *ns,
 	struct aa_label *label;
 	int error = 0;
 
+	/* Profiles that allow creating user namespaces may lack setfcap. */
+	if ((opts & CAP_OPT_USERNS_CREATE) && ns != &init_user_ns)
+		return 0;
+
 	label = aa_get_newest_cred_label(cred);
 	if (!unconfined(label))
 		error = aa_capable(cred, label, cap, opts);
-- 
2.56.1

