Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798166591;
	b=J/JzdgJbfjBUK7pr1jYxIulgwKhI34+hsz0ZPTBoiuV76dueyEAuMh0usyKo16obzJZb
	 SmP8aia0VaIHpVonNj1WO0ku4pSDnY/MSJe65grj/3wvYg/xi53jO/wRr5jWE6kMZ4LvP
	 Ovfdgfhl5igoPWYqqUA8+m0458HLX2lngGJP/Woecyw4G2h09XBm4DFWs6gIFCv0EqKBJ
	 s54caEACkgMCseVITi6ya7aebNUPe3jOyJZSO8Y2Dp4nnYl96i776climW7XFGBqTkzKo
	 1OSDQPTshKx/KHA0gqYw+CRH9ljbHTMfC7Lsoq+jtl8ZydEtbiwsLfknL6+Ytk8uDoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798166591;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nj1yStvUrgCNvmA2/JvyFBEBKnFKzBKZ/PrIWLemGeM=;
	b=2BL/tJeKsfWiUiMJ8qat9O4FiDx40mNk4We7wYRn0lMQH6ZOgL6XIUaaZ9KGKmoGLLPR
	 oo4ZKSzdR9PDgWbXEWtZSqlUwp5xSP3CU7dj9+fgyNgFOabpViF72Fu5uiX2UXFMtXCyM
	 j+G3+rqiCjTH9CUyiSDTDyZ9YKoad3d1mUoHqfOj3ged2fDnlZfjbm6KHJKK5g+BBbkHZ
	 gXFwqMqoGBTQI5xBCMz5rDgQ655jKCQgZRFQokKuJzSkVslmYmmnPFwWGzc4zydGVFJny
	 lq1ORFezykGtkij45Q3FeuRpe3IM+NRDKc2/Ada8F79+L3vprl+mmvZDmDaoBW32kTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=szmdOGv4;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66CFB606A31F
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 02:43:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66CFB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=szmdOGv4
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-ce1d4b727daso1876231a12.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 18:43:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798166591; x=1798771391; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nj1yStvUrgCNvmA2/JvyFBEBKnFKzBKZ/PrIWLemGeM=;
        b=szmdOGv4VxclJUkoTObudRRl9ghy6fza9j1G9yqF4I7Wq3j/58HZXRgKw3eTBaGURr
         owF/HLrcxHSkF4MR2ODeKYV9nPqlywvD0lEi04XGGFYqL+Nso7PMxJbk3e0g91IuEOs1
         XLAn+ZQt92pGAwB9j7vKNyijIuRv9zmr88ekn8IaRXNN9hNuukY6WE6p39XXVIoyGvYl
         Bbo7MxTn9XE26YeOYljdPJtDbuPYSMjiNa+obyeU1m4FgdzjoNiJDwI8uMiUXutaTJsl
         bMa+E7llMj+zO+27F6vSfRR+e21eH2uABl0anISoKUgOCTPt8TLUzkA7k0FmGaI6g5jz
         HX6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798166591; x=1798771391;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nj1yStvUrgCNvmA2/JvyFBEBKnFKzBKZ/PrIWLemGeM=;
        b=qqCRJCEskLRH0xHAX1d1f4hE8VIceOMRcC8iuVF8k4JAN7imhp6EfBsW338CdoAxBF
         CyE9yEWswfKgOKOwxGZNs2vct2tNW3dNko44/Hw2CbOpTaV+FC6GvGEhpVUXH67Zm3Bo
         N9Mpz3cwQvXrlMMQIdaLa3fH/4jJvuIs9W/b9Jzf0kH4YbJILCtmWh77Hjei9nM5XrKw
         up1pCM2K65exlOzvtwcv60Bwxpe395KiLC7gMjraW09pG4ph34dK7dg7NnErqmiAMbC7
         yuFBFhWUDBY5AVSw5qhN9wosMyKFkSMkMUDzKqoL8zT7MZQCMgH92w7zhFZBH9yOYDHy
         ua+A==
X-Forwarded-Encrypted: i=1; AL+hErFy/cRdD85DeJRwOSpmRrgq1ByaHGKDTTzfI01KtmHkcmit8rNyrrIsqafaomicK7g5UNq2pXDXu0iwbcQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uENU/v0nfYsBBZMeTxEOtP1gfCOOShV1POW9KQXdMokGHehLmLv
	Yg3/P7O31RJrVE4G6GFgND4u5Uh9R7t1BLu+YToX32O0GJ4YGJCEI0my
X-Gm-Gg: AZFdTZfzLpWetc0gnqG2v2Fz3ExjLz8nv4oP23Op3nzjkYD1i2khOhiNUnQ/nKXT9k3
	4Ou+iN+FlhhdC7cpLa/87FExLI9mWh/mQwV3UzeS5mfirkDOODUOfexr9h9gZofeJ6QZy4BP1ee
	N/HSqoLElkfC607rpvr+Ht2Cm7cXArTRVfIWoZczNOCmnHGJrCfeeulzBQu0eoNvacoDT4N/W9U
	ykoYLNPY4pF6Rs3YziUs3+bKYMOWpxKDLRHU3MU1uHtoqDt+1q8CqLO1X07hLZpuQ4MUa6v1xLl
	BaJ2phiJ5E1TuzCELrmv9j0wlZNjyUtlyFm7FjC1BhhZ5ZrHqjUyBYGHkaPcj7WTx/XQg4UO1LN
	CzLtmMlGmUrnRQKmEsX/9zh2geMTvmfHAtsl5vZqyqHyQfgJgQ3MvAG6R/eUA46JqMHJBFJhycr
	0dLB4tyLseB+BXozIxZJJt1gmFVy0QY/pRYHGkSbp2S6nYk1UGOGq5bdFbS0nD9itOsFaq91/c0
	VdQd0P2GP/3ErUR6rvYQe38gc9m/U18p5fkM74kLRDEnbsmYkqalEuQwZPmmI0Wyttf4vPxM903
	ERRdq8JRL7NWJ/VyL0JKIs4RTfYtJYkSZSAriNdlO8UbiaafjP8BkwXEsw7GFyA5+p6ri3v8roi
	sdDk3gP8//lEz
X-Received: by 2002:a05:6a21:608a:b0:424:fe1e:ecff with SMTP id adf61e73a8af0-4306be78e66mr8332113637.12.1798166590729;
        Thu, 24 Dec 2026 18:43:10 -0800 (PST)
Received: from archlinux ([2402:e280:3d52:6ed:433e:591b:123:597e])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce465f05a12sm1162177a12.26.2026.12.24.18.43.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 18:43:10 -0800 (PST)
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
Subject: [PATCH 2/2] apparmor: don't check setfcap when creating a user namespace
Date: Fri, 25 Dec 2026 08:12:54 +0530
Message-ID: <20261225024254.88465-2-danishkhateeb03@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261225024254.88465-1-danishkhateeb03@gmail.com>
References: <20261225024254.88465-1-danishkhateeb03@gmail.com>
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

Skip it.  Profiles still control the creation of user namespaces with
userns rules.

Fixes: 2397c70f7645 ("userns: Let LSMs deny the CAP_SETFCAP snapshot for mapping uid 0")
Signed-off-by: Danish Khateeb <danishkhateeb03@gmail.com>
---

Notes:
    Found while fixing the SELinux side, I haven't seen a report for AppArmor.
    
    Tested in a VM by loading an SVG with glycin 2.2.6 under the unmodified
    glycin.bwrap profile from AppArmor 5.0.2: it failed 3 out of 3 times
    before and works 3 out of 3 times after. I used bubblewrap 0.11.2 for
    this, because the profile doesn't allow 0.13.1 to create /proc, with or
    without this patch.
    
    An LLM was used to help with this patch.

 security/apparmor/lsm.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/security/apparmor/lsm.c b/security/apparmor/lsm.c
index c5dab791b1a2..0162c66d7986 100644
--- a/security/apparmor/lsm.c
+++ b/security/apparmor/lsm.c
@@ -202,6 +202,10 @@ static int apparmor_capable(const struct cred *cred, struct user_namespace *ns,
 	struct aa_label *label;
 	int error = 0;
 
+	/* Profiles that allow creating user namespaces may lack setfcap. */
+	if (opts & CAP_OPT_USERNS_CREATE)
+		return 0;
+
 	label = aa_get_newest_cred_label(cred);
 	if (!unconfined(label))
 		error = aa_capable(cred, label, cap, opts);
-- 
2.98.0

