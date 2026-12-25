Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798166585;
	b=Wvyx2xYZ59UK0VqSUgkV/v9wR1JGXaMrhcK7qjUQM2dk7mtC+VMdpp3Msrv1xGjSRU2Y
	 +qdOt2gOc8JXdG6woU+7mmlFXWoeChuzCYiwAd3sMbAwsK0oUoMGbgk3FQg5/SXKccaG2
	 h1f9cYZirQtsDrtvGKgBpuxw0uXFr2s76N2rORVQi2OX2GfDliJl8JI4xQH+PD+k/GM8Q
	 RbnYufFH938DTADyPuaTLE5gVNvRyJanp1WCzxE0EIapk8myjp+cDorGPpb6Ghp2lZ5YA
	 WcEz5qAxYmCMbnF2NHtTOvVjerPAPb6vdqNrxD0aK676cknGlCJfyGBVrbLQ6riagSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798166585;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cAWbMb1iE4QrqiZsJ0kaAPbO9cEyktzgSE08//QA1Ws=;
	b=V41xNU8L4AnSXdRpYZ0Slw55y+DINxEfspJ/qr5P0QF8HnS/x8u7yfCAgPRP73xRHAkx
	 kw44OZYJX59xocNncsKNl4MPfpD8Yw/QX7TbllLMKhfzw+kUMBjz+V8rwfWN/cuWNAfIL
	 af5CPpO9baSeUpwWoMCcnu2DQ27LHUfuyf2YQN9oUq0/RbzH32fMaYDvitJGqezLVKQCi
	 0gPbPn22494fp7ekC+zsEip/zZGpTgU3O8162vY1MlrdsuHGDVxBkZT8rLvk1ZCCi3LpS
	 wV1MCWWmqyDeY7XIHZ9a99+70x+j5zNitlTCUfhOePvK/mLhwI2tpq/QKuPlWwoUHgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ldk5SFWi;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E62C606A321
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 02:43:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E62C606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ldk5SFWi
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-ce15b24ec2fso1287414a12.3
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 18:43:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798166584; x=1798771384; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cAWbMb1iE4QrqiZsJ0kaAPbO9cEyktzgSE08//QA1Ws=;
        b=ldk5SFWiVznSRlFGiSa6qRKeqKF2fvycgGtH9pT2E4otcwRHzoTXCdcIfjyAwUX886
         cz4rcr3s0OJUW63wUt0yDMVuNnAao7IFMp4veDEUK0Qd0k+rPxoBeou/WL6gTHYStKtt
         YIIKlVEmBWg6J/Ef/lo2TGDFBzskyzu/kAFJuoujQZLK+omXVEo1L+x0XNmkIvPhjksV
         MUBDM98dFVn93Btqfi4Cvxyu6zZC7fyG/1MkmdIJzDOhi5ajfklKGHkM0lfsZJjFww7D
         sgo3ZpD8Lnj3wIQZFQvDEzPgB1XyhAlcr1Gf62Xh4s84iktCOgEoJnvYN5ZT8PVy/N+X
         LVgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798166584; x=1798771384;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cAWbMb1iE4QrqiZsJ0kaAPbO9cEyktzgSE08//QA1Ws=;
        b=VlasCZfZf4y/lJU8Gj5nUfAseAq+6f8AScFJgtav40HBWl0sup2XHZ+w8H7QM+maJT
         h43261IjZbPLBUnNcGCzFLVYZA147mCf3kcUF/Vd+LbXjY6PvB9qAB9apMnG/EpMB+2+
         7nFHFbVQauWh+K6bAw/cAIz2jRFhcWci7jSCNB28bwOKgc5FsQwf1N470cBdVU2MtHW+
         1X3LG61RDL4nuacg4q68nf8T+jGpPzw+wrFK/Zn7pXT36DPWTLqwsOdB48OtHjAI5fin
         +P5QsM+wM189T9nYPmAtXpRr0PiEEDRteuVdXwbHszQJpb1lICnV399IxSzrhWZDZSOk
         CxFQ==
X-Forwarded-Encrypted: i=1; AL+hErEHbIR5zdcHe36LPeuqQVF4q+ijYes8uCiq4vPZaw85sNuZz/YJTRbyVs93/yKznrmXDgAy0h1X2iPoFzg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHt2okodbwryZ/SgKeKragmMgj0UiKbAlf8aBiBjnpT6KNdWQ+6
	zmNsx8eiYYVhZgGLCxaHor/ftf2AWZi491nf5I6IOOHfzOgpLR+WPQ2N
X-Gm-Gg: AZFdTZfJ4HbLatDeYaelCYcn7iEQodMTg2ZfGVs62/xd84mQLWhQBn6xJ1DfccvWXbg
	12UTNOenrNl3J0Kand26yIe6i4N/TwYZLi812Iuo96Gr1a/GJ8XXI88i7BXPGYO6lXEQzi59aV4
	+9po7jXLDKC3sVttsxhxUU+jMeF4EzYMftPszhNQaJbZ0NT1WFZkpFY60hqfaJGRUeLg4BAbO0m
	8H9z/MO1B7sPmIYVibSfyZxaHwZsX/iMablUUTnLAOH7oQVM1teQwSslgrM4IcgQh3/9ud4T4sz
	Wd3OVC8Aj2cNsV6RABKwSeOaHJ0METweJmTvCpgcEhEIlH0grsIiAovErZtkulvVpLJQ/mDOyQK
	X4p/w/qbteeOy6YmxZwGh9NpnBMmm3Ra1+3Xk8fj94abkoW0g1kOHupxKXf4HNodBsR6AXHGaKN
	CMjOVMF+d1Pv/Va3nrq//TRtQOgYHa+i73tfrhyZuGxwyKihCyjCZ2SLJrmqW2z8BVVbLVzvOl9
	OUbr4AnnKsN0+p29qHZRBb+FlCxBGRAON3UxtJyMTiyyAZ/5qmKUR7uWACLedfif8hpRRxofA2Z
	RUmQh/YiVfZeOIYQ99Mf8S2FWjmgMRIXLtP7HbCt0flg4/lHADkb7fjkLgo8dx9xTjVdPSufXCx
	cVjBa7T3ecodNcg==
X-Received: by 2002:a05:6a20:10ca:b0:3fa:c1f3:5406 with SMTP id adf61e73a8af0-430dca37a96mr9982604637.12.1798166584455;
        Thu, 24 Dec 2026 18:43:04 -0800 (PST)
Received: from archlinux ([2402:e280:3d52:6ed:433e:591b:123:597e])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce465f05a12sm1162177a12.26.2026.12.24.18.42.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 18:43:03 -0800 (PST)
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
Subject: [PATCH 1/2] selinux: don't check setfcap when creating a user namespace
Date: Fri, 25 Dec 2026 08:12:53 +0530
Message-ID: <20261225024254.88465-1-danishkhateeb03@gmail.com>
X-Mailer: git-send-email 2.98.0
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

Since commit 2397c70f7645 ("userns: Let LSMs deny the CAP_SETFCAP
snapshot for mapping uid 0"), creating a user namespace asks the LSMs for
CAP_SETFCAP, and if they deny it, the namespace can't map uid 0.

Existing policies never had to allow that.  In Fedora, xdm_t can create
user namespaces and has cap_userns { sys_admin }, but not setfcap, so
bubblewrap fails there:

  bwrap: setting up uid map: Operation not permitted

"bwrap --dev" maps the user to uid 0 in one namespace, and then maps that
uid 0 back to the user in a second one.  It has all capabilities in the
first one, so this used to work.  GTK loads images in such a sandbox, so
lightdm-gtk-greeter aborts and there is no login screen.  The check isn't
audited, so nothing is logged either.

Skip it.  Policies still control the creation of user namespaces with
user_namespace { create }.

Fixes: 2397c70f7645 ("userns: Let LSMs deny the CAP_SETFCAP snapshot for mapping uid 0")
Reported-by: "Dr. David Alan Gilbert" <linux@treblig.org>
Closes: https://lore.kernel.org/all/ayr3aPtaYJyujvp4@gallifrey/
Signed-off-by: Danish Khateeb <danishkhateeb03@gmail.com>
---

Notes:
    Checking cap_raised() first, as suggested in the report's thread, doesn't
    help because bwrap does have CAP_SETFCAP in the first namespace.
    
    Reverting 2397c70f7645 would fix this too, but then a task that Landlock
    denies CAP_SETFCAP (new in 7.5) could still map uid 0. With this series
    that is still refused.
    
    2397c70f7645 is marked for stable. If it gets backported, it needs this
    series and 8db7265b44a2, which adds CAP_OPT_USERNS_CREATE.
    
    Tested in a VM with Fedora 45 (selinux-policy 45.23-1, enforcing) and
    a79543c10b20, with KASAN and lockdep:
    
                                      before    after
      lightdm login screen            missing   shown
      in xdm_t:
        bwrap --unshare-all           ok        ok
        bwrap --unshare-all --dev     EPERM     ok
        unshare -r unshare -r         EPERM     ok
    
    The namespaces setfcap_test selftest passes, and the results of Landlock's
    cap_test are the same before and after. I didn't look into the HDMI audio
    problem from the report.
    
    An LLM was used to help with this patch.

 security/selinux/hooks.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/security/selinux/hooks.c b/security/selinux/hooks.c
index 54bec0ff7680..31315f7e5e92 100644
--- a/security/selinux/hooks.c
+++ b/security/selinux/hooks.c
@@ -2261,6 +2261,10 @@ static int selinux_capset(struct cred *new, const struct cred *old,
 static int selinux_capable(const struct cred *cred, struct user_namespace *ns,
 			   int cap, unsigned int opts)
 {
+	/* Policies that allow creating user namespaces may lack setfcap. */
+	if (opts & CAP_OPT_USERNS_CREATE)
+		return 0;
+
 	return cred_has_capability(cred, cap, opts, ns == &init_user_ns);
 }
 

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.98.0

