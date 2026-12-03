Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796304872;
	b=C92cpCmmaqT3cq+CXQpZcTcWRv3rozhjgGlvwue/koWr1ih3jt2MV9C+yGELCtOEcUKf
	 GaHCW7JRFscArjYNfbscB4Gpaalmmyw2lzOO0mlhAevx8V9EkN1sCCf7dtkU9rggLUyFs
	 3oiO/FcFtyDA7fGH4oux6FeF3Ge6x9Gq4fPdlXTYj6iiwqIE1Mp7y9zR9eaunM8dti3Gl
	 9o6pN54VjKSY8ZC+xVsYXwr/4af+nTWaSX8Z5RmI5XFWMt7agl6fUl3+G/l+IF5Qnk37I
	 tlz6mwOSJoOJnNmqV1f17jKjXvZ0TdAxYR0Ph1jP8tYaUwDm73Vvmua14DseSbghUtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796304872;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uxFwXZ1LYgIqhY4ePLQZDKVtHBgSh+e1ND+RR8RAU54=;
	b=noNp0nrx6oQR0dPUUuyLqaMXO2rdNGb4vAhU5B+VbQsyiRLrJNshSHmq0FBPHtCNQfXt
	 gJLE1xtKQTNdSDUc/JSGt3o6x9ZDFp7D7n1U/fYibdczhxM9jFEKL4TpZlFMfmYO3ONcY
	 HLqoGw27XVPy0DJOLOq/tbwfTHXawa5tn6xnYZr0m7lObTFBvHVdh3WNC2tpbEoCy6VKE
	 JBdyuuE1wd+PlmNKBl9rjlssWmiyy6b+LmXOcB4TFxMBZuWXAcKxnHalDYYqNcal1V7DN
	 n9EU1LkJPzKMx/u/UTokWpioakmrr8dYAFPEAoQ75Iwq9+ztYjDBwOzvpF44s22B8Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LMsgzZfn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2759606A335
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 13:34:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LMsgzZfn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32EEF1F000C1;
	Thu,  3 Dec 2026 13:34:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796304872;
	bh=uxFwXZ1LYgIqhY4ePLQZDKVtHBgSh+e1ND+RR8RAU54=;
	h=From:To:Cc:Subject:Date;
	b=LMsgzZfnX62m42mlETGlzBhIOGE8po8lbSgQumcoeyx5NmNzxqa1LMY1BzEY9EKDW
	 JJ5tgTHFjktVxOZBBAlPOs9yYaQMcbEThgOhUNS7SW3hrGThqaDFOW0b4ICaz+H3+5
	 YmpT0Qx4At0aA0AkjIQpApjr993pWPy0SUKTYy2Wt1Z7FvT6YFPycCVD+XGAMxWO5V
	 0sBckeVlp3YuAyF2NVpRbB20KLZjmy0wPfZmucdQHx589RnsGNUySlcWbnIkFpilyx
	 laZIqASp6uMql/kyFdR34aTXZ7i8PLPVhNh6TnE1J054s/xj2tUnL6yjnuk1JX1PhS
	 WsdKzUQ5d5cAg==
From: Sasha Levin <sashal@kernel.org>
To: Matthew Brost <matthew.brost@intel.com>,
	=?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
	Rodrigo Vivi <rodrigo.vivi@intel.com>
Cc: Tejas Upadhyay <tejas.upadhyay@intel.com>,
	Arvind Yadav <arvind.yadav@intel.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	intel-xe@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] drm/xe/debugfs: Fix the indentation of a return statement
Date: Thu,  3 Dec 2026 08:34:29 -0500
Message-ID: <20261203133429.3922057-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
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

Commit b2d368d1b266 ("drm/xe/vram: don't let firmware-confirmed
permanent bad pages decay back in") added a tab in front of the last
return statement of inject_mempage_offline_trigger() when it added an
argument to the call. The statement now lines up with the body of the
"if (pfn == 0)" above it, and with CONFIG_WERROR the build fails:

  drivers/gpu/drm/xe/xe_debugfs.c:124:3: error: misleading indentation;
    statement is not part of the previous 'if'
    [-Werror,-Wmisleading-indentation]

Remove the tab.

Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20261203111901.XsHwVygi-lkp@intel.com/
Fixes: b2d368d1b266 ("drm/xe/vram: don't let firmware-confirmed permanent bad pages decay back in")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
Based on drm-xe-next (9aebc8e32250). Built xe_debugfs.o on x86_64
allmodconfig with clang 21: it fails before this patch and builds after.

 drivers/gpu/drm/xe/xe_debugfs.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/xe/xe_debugfs.c b/drivers/gpu/drm/xe/xe_debugfs.c
index d4e7fd0b11012..52c50496fa352 100644
--- a/drivers/gpu/drm/xe/xe_debugfs.c
+++ b/drivers/gpu/drm/xe/xe_debugfs.c
@@ -121,7 +121,7 @@ static ssize_t inject_mempage_offline_trigger(struct file *f,
 		return xe_ttm_vram_inject_fault(xe) ?: size;
 
 	/* User provided PFN - convert to DPA and inject */
-		return xe_ttm_vram_handle_addr_fault(xe, pfn << PAGE_SHIFT, false) ?: size;
+	return xe_ttm_vram_handle_addr_fault(xe, pfn << PAGE_SHIFT, false) ?: size;
 }
 
 static const struct file_operations inject_mempage_offline_fops = {

base-commit: 9aebc8e322508d912451d9904b124bad09fa8dae
-- 
2.53.0

