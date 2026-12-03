Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796325340;
	b=p4dreur2NQGc+zUdb1yqAUVBv0CfZ6uTS2US7JIHcoVQPi09JBHf3Vfs77RI82+ANiRq
	 8IhZNsc3euuvm4OLHy6Aki2aB/Zy9zrsGYwZ4tOSO38OC+0j9YW4XS6Cyg2DoJwF36GBv
	 qhohEYZX8IFEjkpB3NOfOTemA6EHx+6UHLrFcBtbqGsNG/jZ48RCgDxZo95bqrCJZnTy2
	 FIJxhx1h/Tzp2r7dMPAgPvkyy37H9QymDODtTTTueBMas0AE8wg8sgzKRK4s+eKHZNFpp
	 joAF2Yun+4iuhhimQ0+XwpSPhyV5NUAddx780QTD3/cidqHSe1ppQWewv9X3DYBHj5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796325340;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id:X-Stat-Signature:X-Spam-Status:X-Rspamd-Server:
	 X-Session-Marker:X-Session-ID:DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=oxxjwVL9fJTPz0qxHFirNDBMz/v7Uah3JhXLIsvuIb4=;
	b=B1tKxmhsCk+Bv0uwF8twEuD8s2c77VR0p/7V3/RpeTYkKlOgTlAoBR2E11nsbU8pDdHP
	 WExxu3wpl6kR/xmMXOdqsDCO2AXYVOvik4PYU+qu+OJB+UopKkdpBLLokHq10njglHKtp
	 oGfROpBC+WnKvcvp/UcjE+v6VUpQCy9wrc5Tdg32OaD6HUm7VehJf/vHRVr1Jdl5uQFwi
	 9sIqMfYz8uOegiJb4xYaaX4NP9IhBvqkwXMMZkbxB9PhVfkewxwqToDMoy8zRq6ctpTVP
	 o9+1EeM3KTHrylHQ5B7aJoiNCfB6JEJuIK/j24sIqjKLRuagq0f6rPQBRKemOcfRZIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=hEuJH1bE;
	arc=none smtp.remote-ip=216.40.44.12
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90C52606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 19:15:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90C52606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=hEuJH1bE
Received: from omf09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id C5243A00FB;
	Thu,  3 Dec 2026 19:15:31 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf09.hostedemail.com (Postfix) with ESMTPA id 2BC1E20028;
	Thu,  3 Dec 2026 19:15:30 +0000 (UTC)
Date: Thu, 3 Dec 2026 14:15:28 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: LKML <linux-kernel@vger.kernel.org>
Cc: Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers
 <mathieu.desnoyers@efficios.com>, Arnd Bergmann <arnd@arndb.de>, Yury Norov
 <ynorov@nvidia.com>
Subject: [for-next][PATCH] kasan: Include linux/instruction_pointer.h for
 _RET_IP_
Message-ID: <20261203141528.2e7d6335@gandalf.local.home>
X-Mailer: Claws Mail 3.20.0git84 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: 2BC1E20028
X-Stat-Signature: y9ag1w16kn33gpyp77hcyswjrd5yy676
X-Rspamd-Server: rspamout06
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX18udKJS8WE99jwKva/PE7fwE3qob2s/E3s=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=oxxjwVL9fJTPz0qxHFirNDBMz/v7Uah3JhXLIsvuIb4=; b=hEuJH1bEdZlCOllfOQAlu2AYXaP4bO/+7m3Wk4at23p6z8Q+oCjtFhd5E9ztRlgSmGP7nakWtF49xoHRJSkdVDTlN/DYCvLZDZs1LOdXZDXNMQbXmDoeO8IEx7Wy3b3jilke8R2Iq77bC9/xlezwdLTYap2G487YCFg7mECT/2g=
X-HE-Tag: 1796325330-189989
X-HE-Meta: U2FsdGVkX19+ewgNqcoJ+wQLzW/4Tg7PYFVRwIApaES2H6kmCvZMPbyeylNfPoCS5+eyhstgdTWOLGMcPLID/rfxsE1jNSTv7phQY3dSgGltTxIq8IJaYlLr+uXHOvQ+9em6AZjNA9icxmU1PNCIV7M5h4bZFBZGRkpFjgHASaMkiem/ps1h3CDaCXcPMcUQQ7DKmjs52NMFPcLK9h3LEBpGF9D4mWBs3t8BogIbUS5l2GiQc/dYvjUOwM/41HFjYjRDcir752v40yGECEgpAYRPHdatoyk+jOJ/6bUd3fZJ7ajojb927pHr+6KdKbFuIRc0RMcZnFnnZW5YtiADP4aK6b4HeU5UbGZ/3kkr05Tg3UDS44JN29/RjwVvQXLNFqfhMkFntsFWDzFK/sGl5utFw37fcj5w/OtHTU9OUAN8G68xD1/2WujamS37SZF4EviCnJ+0/RiE2qoKe0qia6/I0k5hUKwcvVQZrB5yLleexvzvVkZjbnfGBTTT+dIqC+ZcaBGwrg9IZ3htwuPJnFwzOt9lOsOy


  git://git.kernel.org/pub/scm/linux/kernel/git/trace/linux-trace.git
trace/for-next

Head SHA1: aee1deaaf7bca2f1bb8c48cbda2d5127449c6895


Arnd Bergmann (1):
      kasan: Include linux/instruction_pointer.h for _RET_IP_

----
 include/linux/kasan.h | 1 +
 1 file changed, 1 insertion(+)
---------------------------
commit aee1deaaf7bca2f1bb8c48cbda2d5127449c6895
Author: Arnd Bergmann <arnd@arndb.de>
Date:   Tue Dec 1 12:03:30 2026 +0100

    kasan: Include linux/instruction_pointer.h for _RET_IP_
    
    A side-effect of removing trace_printk.h is that the instruction_pointer.h
    header is now missing in kasan:
    
    include/linux/kasan.h:202:43: error: use of undeclared identifier '_RET_IP_'
      202 |                 return __kasan_slab_pre_free(s, object, _RET_IP_,
          |                                                         ^~~~~~~~
    include/linux/kasan.h:248:28: error: use of undeclared identifier '_RET_IP_'
      248 |                 __kasan_kfree_large(ptr, _RET_IP_);
          |                                          ^~~~~~~~
    include/linux/kasan.h:313:52: error: use of undeclared identifier '_RET_IP_'
      313 |                 return __kasan_mempool_poison_pages(page, order, _RET_IP_);
          |                                                                  ^~~~~~~~
    
    Add an explicit #include for this.
    
    Link: https://patch.msgid.link/<20261201110338.3808493-1-arnd@kernel.org>
    Reported-by: kernel test robot <lkp@intel.com>
    Fixes: 4b9cae768eff ("tracing: Remove trace_printk.h from kernel.h")
    Closes: https://lore.kernel.org/oe-kbuild-all/20261127050911.yRUv13dj-lkp@intel.com/
    Reviewed-by: Yury Norov <ynorov@nvidia.com>
    Signed-off-by: Arnd Bergmann <arnd@arndb.de>
    Signed-off-by: Steven Rostedt <rostedt@goodmis.org>

diff --git a/include/linux/kasan.h b/include/linux/kasan.h
index c1ac7971601e..b441c857b231 100644
--- a/include/linux/kasan.h
+++ b/include/linux/kasan.h
@@ -3,6 +3,7 @@
 #define _LINUX_KASAN_H
 
 #include <linux/bug.h>
+#include <linux/instruction_pointer.h>
 #include <linux/kasan-enabled.h>
 #include <linux/kasan-tags.h>
 #include <linux/kernel.h>
