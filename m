Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798441014;
	b=12V1Tp+0o3ZdeV4kONjB8kGu/b6odUZov15XKzGycWi9StXBvLSyAhhZFh0o25UNqom9
	 eaS1a2v3Ldp8irUZjgmj7bO+03/4e5nb+HsF7x3RJeWBEjVulBYVLfMvK+HE4MZyLcWwp
	 UUST/s/RTvk8BeE6Rm0EhP5b9mmF+RpOlyhYmBi18ivxRgSoBpFOKh41OhN0EXjE7omWh
	 Z0IVzyxVzU4rCTkl2PRViPsWiiEj5mkL9r8GaaG0IZYAFI1JiWZ/4D4JTSYjbb//aG+3t
	 kX+V63pf4IKBgCloPP4S0buXG5mM+aIq+qLYec0ud6z9VqnDMHZA6soN9iTN/VgX/gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798441014;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hdrcrwsCvVNd3slohF0CsAyJNox/46Ih/CMot6CbceY=;
	b=ltAhPVFRPaglg4i0bkJGRXWBoDGJryl4vxQaveXOTdKn8TiBs7XgDiERA4RVEr3OAvBK
	 pXPUycV+I1p9Twh0+qh2dCm4GSUvmL8SbjOON06liOAWPdv5jeCZw4LFgX9B643YlWGh7
	 iALf4UNs/ObUbRgrsfkmO94Lmr+REA/2irSkaMRmsx+7dqSIkrAq0/3G0j/it56uciCkc
	 4eIJNMDrVy03DU2UKGU1W7kfKRCZ8FeO4wgexjk0P3sIfFrJYyPDFdkHcEpyXnTuTIJzt
	 rUX+4AQ8doer2v2LCUISNwg8gdbNb9oDRoq1uUxcQqi1sPzEjT739fnnZcSzxGKL7lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="fm1/a7jh";
	arc=none smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7E73606A683
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 06:56:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7E73606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fm1/a7jh
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-6820c83584cso4150109d50.1
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 22:56:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798441013; x=1799045813; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hdrcrwsCvVNd3slohF0CsAyJNox/46Ih/CMot6CbceY=;
        b=fm1/a7jhrGulLdoqJH9VkbT1dFSylQOaZv6veh1rO0YJGsTEWUbLebPMKFMYw1KHyT
         DAzaz/gbpL6a2X6ySbZ1KcbKPGWZWlX61eSH4dvbp4tOoJ6aBJvd9s7squ7cL30J7Lwg
         wTlP3f+XmYTZUlnGETb/hXaq2NwtrFjDCQZyfXdK5hVZg8xMoolSh7clX6xTAdvsviqT
         N+AQNHMdvGU8dj2n/XZ8JqwFjv2EIgSlTsJr8d6yshEX9xeCllvAvtDagpGBBvvExjDa
         Gv32zt2FKcOCcfs+jvgOMN1rTtJgKe37lvlsuCXaeAmo0qWne9LlEJlY1ZRsUwKFcL/x
         IWng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798441013; x=1799045813;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hdrcrwsCvVNd3slohF0CsAyJNox/46Ih/CMot6CbceY=;
        b=1Cpmu95zt9HR4ra6E9WAKgGr2hgWF+/g0JafIUXpO1XK+3KjMSgNqQ9g2ji5LFxg1j
         BqY55begtzPm8vDlxNWxbydbPfImX2H0feRoRzrNoRcUU3hVdOP7gBEr0DMGO6CRerKr
         ys8gcinCUinXpzLIHWL7DSBndnRnZY3JV0RufQGpaoP1SVuFmu5uVjvMXu1WNKyw/aPX
         kavCci4ZS3ZcucCnqLpn+yKkIS7RbRuteXFhH+x77j5UXnwNqZ5WgOkTCmVW38SpclY6
         dT5vyPwKW7jgptn9oquw40J3WVESFmjYYErUM5iL5ADMat1s0POOqU69XxC4SSt2fBrJ
         Yd5g==
X-Forwarded-Encrypted: i=1; AL+hErFkqnIyncdDQtDUO9CfdJaEfG33dtp0gSiwj0yyY8T6gmM5Oz2IUqWs7AM8MzC+5E9/23sOT34K2Edmtzo=@vger.kernel.org
X-Gm-Message-State: AB4q+uE/OlBIBEpTsCjWIYloFiXvYi/dUSBE/M0HvpkAKWcDXtwDwJKn
	t9S+V8ErPP/jrqfVZgSBIpVCqtjtr59Pby5CaNpBt+B5TkQ53eiDmRwT
X-Gm-Gg: AZFdTZd4awRtqwjD4BcGkGoOu+HFDCN/rBO4tnLwfsT4vwiDJ3IzzF9dvjVg8zdU69g
	hZa6P33zaxAGERZaQ72rM9Wu+Do1K5VoWnMBigTZU/5Gy3+LHkfLtnE4opPuV3ClwraoD8OZkmD
	QdowqAGtiAeOQdQh6DvOt8Uz/pYNgEd9ZP/8bw/tqB5rj2DmEFgxV9Ftdzy7xrj3hE7LHV5uohy
	NtDD5toVYToPX5xzIeci4Z9fwBpZCeMBJUQLuAofQPs/HwLGo8E9UQIG6wAk0MV06Ev5vI25xYW
	byW0knS3+YINdeycAfTiJ9fyxX0BbfrxoNeK2WVjFsBpNic95J4GxAQntJVfxnGjkq5iy4QpkE7
	WUKe/Nz5xIO1wNo+g+qRgYUsGcgZ6mOvhTGn4HpPQPwTN/qLAJhvMCPZu2n2UYBwD5gAfJhMoOm
	Mw+zvWEfG0hkje1kgylFJsy8pJy9f/Bk+TPGIpBRamsxhbRKK4f1AKWPAIse6OZ8AKxnf/+2jaI
	tX2nEJGpE4TC6Yvsa+JIEFHlfqqeXUVRpvODLesE1d5ZzgDuspFzmni50fxx7n2I923CIO7IrdR
	2SUAZt7y+AuRMC+C5383azriTffkRd9sKA0A+gd72639hyzlg7A3EpGa
X-Received: by 2002:a05:690e:1448:b0:682:2ee:6d54 with SMTP id 956f58d0204a3-6820eb6daa5mr5118957d50.89.1798441012752;
        Sun, 27 Dec 2026 22:56:52 -0800 (PST)
Received: from jdoh-CompSec.. ([141.223.124.60])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681d94bdc0bsm11672780d50.13.2026.12.27.22.56.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 22:56:51 -0800 (PST)
From: Junwoong Doh <jdoh.kernel@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Johan Hovold <johan@kernel.org>
Cc: Jeff Layton <jlayton@kernel.org>,
	Christian Brauner <brauner@kernel.org>,
	Amir Goldstein <amir73il@gmail.com>,
	NeilBrown <neil@brown.name>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Junwoong Doh <jdoh.kernel@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] debugfs: fix refcount leak of parent dentry in debugfs_change_name()
Date: Mon, 28 Dec 2026 15:55:36 +0900
Message-Id: <20261228065536.3742713-1-jdoh.kernel@gmail.com>
X-Mailer: git-send-email 2.34.1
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

Before calling lookup_noperm_unlocked(), debugfs_change_name() holds two
resources: new_name allocated by kvasprintf_const() and rd.old_parent, a
reference of the parent dentry obtained by dget_parent(). So, they should
be released if lookup_noperm_unlocked() fails. However, commit d412ff9e26eb
("debugfs: Fix memleak in debugfs_change_name().") only frees new_name,
which leaves a refcount leak of the parent dentry unchanged.

Fix this by rearranging the cleanup routine. Move dput(rd.old_parent) after
out_free to release the reference of the parent dentry if
lookup_noperm_unlocked() fails.

Cc: stable@vger.kernel.org
Fixes: 833d2b3a072f ("Add start_renaming_two_dentries()")
Signed-off-by: Junwoong Doh <jdoh.kernel@gmail.com>
---
 fs/debugfs/inode.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/debugfs/inode.c b/fs/debugfs/inode.c
index d66a92d8e72a..c719d5371332 100644
--- a/fs/debugfs/inode.c
+++ b/fs/debugfs/inode.c
@@ -875,9 +875,9 @@ int __printf(2, 3) debugfs_change_name(struct dentry *dentry, const char *fmt, .
 	release_dentry_name_snapshot(&old_name);
 	end_renaming(&rd);
 out:
-	dput(rd.old_parent);
 	dput(target);
 out_free:
+	dput(rd.old_parent);
 	kfree_const(new_name);
 	return error;
 }
-- 
2.34.1

