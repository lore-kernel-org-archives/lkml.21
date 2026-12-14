Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797276620;
	b=WuPawAmMIlWt6YjWU2Ks3pU46BmT1z6qqs4UJ7tkYUc5QQfc2mXSSJWe8TN4Xo+P4qHu
	 eMzv6eXMTp/adpxNVgKYC8NUKDopgDMdHJqBZwLnGs7wQoYgKW2FpPmDmEz90w/2j+Ouf
	 EQ7lsa+txpLP+Wp/4mxABO7iqDNZMC6EVrRNP+rJ7WF9cBcU8IsEeRf+5DLSbcszQ96bs
	 /MYIDyUySREN6BtF/k5I4Hi86z1HjXsKLcMbwFY0oBf4/XWBnhK04ToFi8Iisz8D8bUFy
	 6NMB/BZki7Z0QSbtuswoeWS88NwJNHEGP4JPegoUpjG4z7SylhZWQLZD59xA/cW+GwA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797276620;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ZSOMELC6gHD26EsWp2TwxWADibUDx7ewiM2J6SHXS3c=;
	b=3PXczn6Gj2YYaKgrda+u4Nz1ISS03DrmCyY5JBVFh5slrQpPn56lR3BFvN2L0GODaAvn
	 3ws54UoGnK1lsuRq1M/FxeVGjdWzN/WRk3szde8kxvd3ZUitXAQCnHtZdWx0RbdlguXOg
	 GeW5wdJtMzcJ33/rCVgrEMTDbqKMvPtQBuHWrCd6LDG8qOeu5c0NZkqySrpjxHpONyeRm
	 VZyY+n6JvaxkKb+2U5oXoGzYbfsk8x7EGPQtfCzf+2x1yEp1rQjjr77Ytf9J0INaw33Ma
	 54p28g+GwgiblDpT+pGWqZ/pdDoiN+Mag3MddTsMX76zxFeu2P0qexc0hb+XCZV5dNw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uWXRMRK8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.174
Received: from mail-lj1-f174.google.com (mail-lj1-f174.google.com [209.85.208.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2FC7606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 19:30:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2FC7606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uWXRMRK8
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3b04277e6f6so34050311fa.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:30:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797276618; cv=none;
        d=google.com; s=arc-20260327;
        b=SY2JFWrpYDDZBapi6QS8j7tRP7sZzuTTYTedZnQ4W92qoLGKV55qHHETJRvYdLC880
         D6LVSmjwU8Pv21uc0jaG2MxD6idOvuyFA2pLj5A+KFGnGycStASzzZ7OIZURYjuGvw0P
         TAI40zLjzVo+Lrtggxsyd97+YcLJRYjOJIc7FHML7EbzSvyIXmc+gfSQW1Bnj4VM6hoJ
         kjB6qxWofWt8FX6fGyz7BJWkiYe3BFBDf5u3QcLQi23oSYGHDBK+cyPmsFCTuVRnfqDB
         Heetyc3XfAzwoWr5W8gQ2XZS20WPN3Cn2qzyXnGSR4xyJLlk7y/R9GBbfv3bgO7Y8Jsj
         zYbg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ZSOMELC6gHD26EsWp2TwxWADibUDx7ewiM2J6SHXS3c=;
        fh=+SNitLN3g0W0ZrGUUU1u4XQwLitlLlNaRVka9XtZeQQ=;
        b=MVLAdkbVnYqXy9qizOR3BdY9iWd0ESoJzE4rBZbYq+ZR2dGTs6C8AlDFRTpSwbp3k0
         FO7fY2N5rX4OQG2bjktZuQL5SpJJswaVK1raPpq/JUlAWOmU1RbQ2t0aLxUtoVdTVvf4
         tijuJt7I/Kxk6BwFfj0HPqDn3LXMrrVSEkffeR0IdX4FRdu+oQZ440kn2YmwcZzlvpDn
         Dq29XpECvg2XCqIqXqnQdCkK1u9kgpUpPREdZWWfbsdZnNi+FXpZcDtF9HC0urXQXcCO
         RPnnrQu6M7O6ojklGnsJSEtHkTlnCRYu9U5OoXfvpEt9eVfNmocCe3CL802PsKdeZKth
         Q+uQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797276618; x=1797881418; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZSOMELC6gHD26EsWp2TwxWADibUDx7ewiM2J6SHXS3c=;
        b=uWXRMRK80YseWpoyECJwaSiMb4qtcNlsZwmR+Yqea5PL68TyEZiEckmTRVyI8RQN+R
         7+BE9xWj3Aj9yosfQVMBzrxPwTFguo1m8sBnIY+zoyXXBXGivpH8No98gU0UQgt75qNz
         KE7qGlfeaL+5pA7mvbrva0pHsjJnXQdrkpNWynC+GeyY6BgEF4jP4FVq5cheRhRUGxov
         v1C8iTmKrMgamAZbJ94/tT3CMLnJGjm7BvLUM2lHcyazpWYa6Gg5zRv2kNfq4L9uqs2+
         Vm8QCVti2xQ9jV0oOrVWL/t5hyCTYu5JGm4aB06zeMnxaLaLBzwfY1CKZkAUnL2grGrx
         9QSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797276618; x=1797881418;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZSOMELC6gHD26EsWp2TwxWADibUDx7ewiM2J6SHXS3c=;
        b=bE0o3yUF9PfYJEMwCO9Ccqp+9oIghOshL91tl9za2SLp+pnsz1cp7ZQuRdxGck5Sx/
         ZWNPPOPQwAhKKaTGQ/gmy69cHvduWwuOY2noM3nODrzLX9VSkHSmfM42rA5NpI+X7r5Z
         doLoMGLQirCJd8lQHQvsszZYpkysmmF5Ih6gpVaDHqhfPcGW3I/UOI/uvVcoW+Ib5ZXE
         B4WzxfPdmSMqNHyL0winQVAC3HL+cfsc4v+IcFAq8chJuMRNLFrmVvdYzpN+J248WKsM
         QfclZhkdPVxnNMkBT0Y+pZ/LTSNG/8xG3tl8c8nLBtQnkHUhHBm6x0N0WzdaH9Edkmnu
         8vrw==
X-Forwarded-Encrypted: i=1; AL+hErFj3gb69A5b8luSZGOI/su6i4qRU/DbqU8gqEg+Y6EaVO2Y3lgTygMC1P7vvT4gEmd3wQA6fjwVvtYAXrM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHao2OKXcytQnH158aqPd4B6y/dp1CpL+rJgPH/pv4GRKdEXfPT
	V72AgLP/6Oy3F2c9ALgNfkamSLfg+yZ4PpQfkbrKx3Al8dRMR2GTFBHu8AgeKUky3rROC0bRKBg
	UFg+adQCChKLMpLsnYAuI1BQaIbfwPBs=
X-Gm-Gg: AZFdTZdBrWHB7aBB5Rq2PMWqrjCPuV4eoscL44cgYFRs8gTKvaIv7E2O6zOePe9dpab
	pJRUN3/kdzGiujrxNoWJQ/yRgO8e1PVlbW0vMh/Xyy3GwT3so+XXEavCaBqjTfTLCbgWbpQBdma
	4NcKZeOlhxkvQOdxOkzTEYIl1i+YaGIKtaXhDbi2VvlLtMJ8Tw1PGXdnLFdCZe5ZAK7TpM+NSx1
	8j1JHY6VS1s4qbhi/n1F+1l2jAd6khfVe0qPDKvuXQDRg5lTtYW+I5xka6Fj2V6K0kGUuWX5fBQ
	7vCjKl4A1/a8KXvyGJagwFwK8gLRDD4pGd7EXBi2Si3qJhr/4YqSIbzv1YCYSa3M0Cl+MxpZCmM
	zE/LCaR523Qb8tfjB1HGxDejcw0BXiJQMsmtVs27Kyh/cd+FYpgp1KVV8dB9xw226juE/OG363Z
	s1aRh+HAvdm3HaDQ1Pu6AjFRA4fjKxpvoTfT2tbSINRcEMvik=
X-Received: by 2002:a05:6512:2381:b0:5c3:b245:7ac9 with SMTP id
 2adb3069b0e04-5c518360670mr1845360e87.3.1797276617938; Mon, 14 Dec 2026
 11:30:17 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214104354.200832-1-sshegde@linux.ibm.com>
In-Reply-To: <20261214104354.200832-1-sshegde@linux.ibm.com>
From: Matt Turner <mattst88@gmail.com>
Date: Mon, 14 Dec 2026 14:30:05 -0500
X-Gm-Features: Aa3M54pSQYVfMIGJVYW5Vc99s8Qnfyd_QGX3Se7AGqgypQGVozOIUnT1M8Q45c0
Message-ID: <CAEdQ38H8Uup076EdfXWiwi_KzSVFgwcQWpKUvjNZpn3G=F0OuA@mail.gmail.com>
Subject: Re: [PATCH v4 0/9] cacheinfo, powerpc, sched: Move powerpc to generic cacheinfo
To: Shrikanth Hegde <sshegde@linux.ibm.com>
Cc: maddy@linux.ibm.com, linuxppc-dev@lists.ozlabs.org, 
	linux-kernel@vger.kernel.org, gregkh@linuxfoundation.org, rafael@kernel.org, 
	dakr@kernel.org, johan@kernel.org, driver-core@lists.linux.dev, 
	mingo@kernel.org, peterz@infradead.org, tglx@kernel.org, 
	sudeep.holla@kernel.org, christophe.leroy@csgroup.eu, kprateek.nayak@amd.com, 
	srikar@linux.ibm.com, tim.c.chen@linux.intel.com, yu.c.chen@intel.com, 
	ritesh.list@gmail.com, jhladky@redhat.com, blum@kernel.org, 
	venkat88@linux.ibm.com, samir@linux.ibm.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 5:44=E2=80=AFAM Shrikanth Hegde <sshegde@linux.ibm.=
com> wrote:
> Please test this series on other PowerPC platforms, particularly those
> with different device-tree cache descriptions.

Tested on an iMac G4 (PowerMac6,1, 7448, ppc32, CONFIG_SMP=3Dn) on top
of v7.4-rc6.

Open Firmware on this machine describes only the L1 caches, as
d-cache-* and i-cache-* properties on the cpu node. There is no
l2-cache node, so the unified and split L2 paths (patches 2 and 4) are
not exercised here.

/sys/devices/system/cpu/cpu0/cache/index{0,1} report the same values as
before (Data and Instruction, 16K, 4-way, 128 sets, 32-byte lines), and
lscpu -C output is unchanged. No cacheinfo errors or warnings in dmesg.
The only new file is uevent.

There is no id file, though. cache_of_set_id() never finds a match for
a leaf whose fw_token is the cpu node itself, because
match_cache_node() starts walking from the next level. So "additionally
exposes id" in the cover letter is true for L2 and up, and for L1 on
big-core systems through cacheinfo_get_arch_id(), but not for L1 in
general.

Tested-by: Matt Turner <mattst88@gmail.com>
