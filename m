Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796283141;
	b=jrV6K5MHLe/fEDsikxMRZ+Yu5KG5saUGY8zsRubyyumQKTPq0Kn4DhIts0stot/qwm+P
	 xt23Sz3oklBQVb1R9rm2ZXJcjkdLFCA6D7DgddiN5KswJsxCBLlyJ1KwpXwHr3qTT3pm2
	 U4oj/avaWn4YzJYkXtN0xqKNFMapNP8RF+5iNEkc+lhlfWMqigfAjyDS24tq73tNkvPk0
	 REwy/OciIaMDFkp3k7gdJyoxwhd7RUOwwb5/AKCGyePbSpQF+/uLWZ4s9+gh4zrm7s6sX
	 /9uIqKQVrO343EgwW0ksCWzj53uPPZdvHRhz9EPkVOlHKz91nZ83fhxYOKFI9LMW22Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796283141;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=LCKC6AG78aumcY8gvXVNnb7EUwB2qzcBY9llzw+u5Ww=;
	b=5kV/FH+7XuBM9kHz2ZMc0tyS8f6il5XgldwDSgUQ+zw7B2ix49g3JZ4KSKHgu+AUjvdt
	 esRRfnyH5sfKckvu4mCmSMwiOhKWpkz+QALTZFMlCUtFYRI2L3AbU1td3Dnca8edS/322
	 buJxOqITxbEJgcZ54AFi3K8top8f0A43qUgb3vrXpyBZCY0vrwmMMFGnTOMa8CEwvefxf
	 VcQ0tU4WNdS6ovtqNEaC9LFOsLt+HGiIuESHqZukkGPecRYAbnadYw8lLvllau5yIrqlx
	 hA8TsfX6N+admhiji8h5U9CTdXsV1KCkemXRK76/x5CkYXPaTpk8JskPC16UghNXdjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=O5qvPpRR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22EC1606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 07:32:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=O5qvPpRR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 35AAC1F000C1;
	Thu,  3 Dec 2026 07:32:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796283141;
	bh=LCKC6AG78aumcY8gvXVNnb7EUwB2qzcBY9llzw+u5Ww=;
	h=From:Date:Subject:References:In-Reply-To:To;
	b=O5qvPpRRisRQmCiwxWk1xd3eON7UETlNh6uonidfL0Q4CLN3CSrzGUVS9isT1vh8Q
	 5Ng2sTE+Ol7bBNVaOGHNcM8xrT/gbap6apmcvwd1yp4ubrMphMB4hibq/3t/IpMc2N
	 +2baCNhs7hN04aL8CjRJpAaFX9TcUeNW4h9V713g=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Date: Thu, 03 Dec 2026 08:30:01 +0100
Subject: [PATCH 21/21] lib/zlib: update deflate to zlib 1.2.3 release
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-zlib-sync-v1-21-0d4ec56f1afb@linuxfoundation.org>
References: <20261203-zlib-sync-v1-0-0d4ec56f1afb@linuxfoundation.org>
In-Reply-To: <20261203-zlib-sync-v1-0-0d4ec56f1afb@linuxfoundation.org>
To: linux-kernel@vger.kernel.org, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
X-Mailer: b4 0.17-dev-73bef
X-Developer-Signature: v=1; a=openpgp-sha256; l=810;
 i=gregkh@linuxfoundation.org; h=from:subject:message-id;
 bh=z8/LXC/jia5XIus2g9Sifl9CsizeVk7qSh0tUPxTnuI=;
 b=owGbwMvMwCRo6H6F97bub03G02pJDNmCUtl70n7sOnjo+idVxabo1WZ5u9fPmfp/2QZLpbZPi
 mc+Lt/a0hHLwiDIxCArpsjyZRvP0f0VhxS9DG1Pw8xhZQIZwsDFKQAT2SHJMM/+jdKvN+vu6fy/
 Fan3Yq30SdclplsZFmy21H/7PsHA2tHfm3O66EN52y9ScgA=
X-Developer-Key: i=gregkh@linuxfoundation.org; a=openpgp;
 fpr=F4B60CC5BF78C2214A313DCB3147D40DDB2DFB29

Sync the kernel deflate code with the zlib 1.2.3 release.

There were no changes in the deflate code in the 1.2.3 relevant to the
kernel, so all that was needed was to update the version number.

The kernel is now in sync with zlib commit abf180a06722 ("zlib 1.2.3").

Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 include/linux/zlib.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/linux/zlib.h b/include/linux/zlib.h
index 5ceb476f959c..1093faf1bd16 100644
--- a/include/linux/zlib.h
+++ b/include/linux/zlib.h
@@ -32,7 +32,7 @@
 
 #include <linux/zconf.h>
 
-/* zlib deflate based on ZLIB_VERSION "1.2.2.4" */
+/* zlib deflate based on ZLIB_VERSION "1.2.3" */
 /* zlib inflate based on ZLIB_VERSION "1.2.3" */
 
 /*

-- 
2.56.1

