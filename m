Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873013;
	b=EpRO2EDuiv1mnyU+WmnfyY/OGksJUI7pQAajgdB+NRhLRVciEMZ58mivdubEfCZWB++2
	 sRoJ2fFU3O6RSo9wonORfBctARUE2vJbmL4ijQf2FoJLOyIjBDEPy9oh+XcaoS6qMNqu6
	 LqAd581pTpR8dc2o9yz54nEpeCWYCHYXOBfiUt3O8TgLM+ZE7KXyv07AQsmmC3ZCWHOtT
	 tEGX1Cpxjw+eSZTfmatQvbw+Tdfr4/oRLANmgf7kz+Un1GVjaTvjX9aioQGhpm4vvXQq9
	 eHGa6kxGn7KON+NWZ66xGeKHy0d5dZcejJnoYGfU9fXT1RQHsNCc0KwWusA6FFKvzEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873013;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Rspamd-Server:X-Rspamd-Queue-Id:X-Stat-Signature:X-Spam-Status:
	 X-Session-Marker:X-Session-ID:DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=SjXsWH4tpy9+9oCB2t+7pFXXJlj7NlMAJE0yt0l9egQ=;
	b=ZnwzqqK4+beIuRNG6C4uDdI/UZUY5ZxTlOqRx+0HYXYWEVjXt9PMy/O3VKFzaagppuHg
	 K4VIp4ZwifbRc32cWQn4F0AEeKxIUMiMxo77s0DXw0P9rYqRV+NJi3h8OJ/rc7ga0QlKV
	 TQ0tZ0GPBrhsE5/F6y3ty5jneO/sF0o8VuaIIh8ASlH+33BLHP2rU9fA1aCmhtRrWIVul
	 dF/WuEeAq7Q5ZLvj2juRdBmVhNGPtp4gViblZUwvLdi8bmcuc40yEXRA1CSo1pUpp2rtK
	 MsAxTznJ94BJVB/O5fUi71Ls0573VhGQHedv128h/rTbeNXpEv+JwKg328TQ+w5cyJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b="SAlwt/+4";
	arc=none smtp.remote-ip=216.40.44.12
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC3A9606A333
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 17:10:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC3A9606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=SAlwt/+4
Received: from omf10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 2205AA1572;
	Mon, 21 Dec 2026 17:10:11 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf10.hostedemail.com (Postfix) with ESMTPA id 9719C32;
	Mon, 21 Dec 2026 17:10:09 +0000 (UTC)
Date: Mon, 21 Dec 2026 12:10:08 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: LKML <linux-kernel@vger.kernel.org>, John 'Warthog9' Hawley
 <warthog9@kernel.org>
Subject: [GIT PULL] ktest: Update for v7.5
Message-ID: <20261221121008.72e87fad@gandalf.local.home>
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
X-Rspamd-Server: rspamout01
X-Rspamd-Queue-Id: 9719C32
X-Stat-Signature: c88jc5haf5datkupkhmt71wydqtiptej
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX18PRmTqROqdkL7itAa5Uzzdj3p1vwfOeAo=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=SjXsWH4tpy9+9oCB2t+7pFXXJlj7NlMAJE0yt0l9egQ=; b=SAlwt/+4rcHT+OC7WwqvOjEKh6K3ce9AOF8dkhi5azyLI0MUmuvSegP5H5meN4D2QuV1XVD07wuzamFN+5QfgHjnnB6QSYP1jHuIyIGPIB35TAYGQaZ7guAuG8yJjTA4EjRexeLixLjXuyKxVB15n9t7zgW0oECLvM3ZIlTw8eA=
X-HE-Tag: 1797873009-578696
X-HE-Meta: U2FsdGVkX1/m3PRONrT5GuHkXaaOxcH7S/93BtRTKAjfJslgxPCYnh1PexVSbfK3rdV2AFdYxEPkUvz6GnD7NafwKmwEC0SoXACL1bp4GKn4+RQ/6lrC2DVegTxRvRLOfh31xNrYIn9Mu5/1uGwa3R1o7bLDkbZA2+8hevPMwzEXGmhgEKoU/ZNLJ94DSu0ke2ALtFqeP9XOhC0lpjD3Po+REur9Lvfk2TBLQLGODcijteObTOxMrAkjoGXCmfwHVSpoaV7k+iYn124SdyIF6Gy42WzIFPxXXppdXH89+ilFVdAUXCk3qY+mBRrTo1hcuEP21aEMma1NWLDkg+99swoCusvmeVGH


Linus,

ktest update for v7.5:

- Add total run time to email

  When ktest finishes, it outputs the total test time. This is useful
  information to include in the email so the tester can see from the
  email any effects in build or run times.


Please pull the latest ktest-v7.5 tree, which can be found at:


  git://git.kernel.org/pub/scm/linux/kernel/git/rostedt/linux-ktest.git
ktest-v7.5

Tag SHA1: 11897534f6f1391286e28a4f8a416d753204b7a3
Head SHA1: ff26c993cd07a7ca9958e1dfeac4ed6584c01221


Steven Rostedt (1):
      ktest.pl: Add total run time to email

----
 tools/testing/ktest/ktest.pl | 44 ++++++++++++++++++++++++++++++++------------
 1 file changed, 32 insertions(+), 12 deletions(-)
---------------------------
