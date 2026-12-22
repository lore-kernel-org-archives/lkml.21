Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797917551;
	b=094VKuA1x/NqaGpYPKDRhguwERqlDcGKGpm7znLAijEqBBR13H7N7JEOBaJIbr1bEfRf
	 XJpeBZaQ+VCNB8T2TLZhIxLgZkNJgp66nUNNMdmF8sPwjhJbTeg4Uua5+qNLEcuqrLnZ1
	 LuCGEoI9LJZHYe3EgdK7Ri8dhNzyqsd1UJ7w9HYR7LAsMpbF6Ikg/UBnpEbcqma/4c7tx
	 P+8d4s4UloXZGhCgmytDC33Aq8KZ3mOuKnkgFNT6YQwjzkR8VnNaqKGMZutRHHdg2FsQr
	 XeKSdkSvIMP60FH6OIZ03VY+HDs5EeqiizSlxoByv4hFq0oH4HtdlX7qv9xF/rfjH2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797917551;
	h=DMARC-Filter:DKIM-Signature:Cc:Subject:Mime-Version:Content-Type:
	 Received:In-Reply-To:References:From:Date:X-Lms-Return-Path:X-Mailer:
	 To:Message-Id:Content-Transfer-Encoding:X-Original-From;
	bh=lYqGekKtt6k+z90nQVaPMM4wJXwi349P/KpwmcDDt/s=;
	b=pRrWCzQZatrXp0PzaDjm1ZJPNNpEnMb00hhaZTl1WxQmqkz+NMrK2aSMhKQiU3dIAxXo
	 hohbZA0wqQy+G5Li1auOaFIyYHTk9rY41SlKC4WXDRk9QAgNhpWIgOP56UG+rdD5QUNmV
	 W16mr149YtGz4XzsojsfoPF6D3hE8OYkPmijyKt9UpvVI5t2nLCxsIc3HcPjLcapgzsyn
	 1Fi8KuV6EXxwKw23GJcrUHnC6HPIUtBT6xdc19ojpi+UpqZRsZ4hmcoxbLhiQRTnsJyBE
	 96CO1ZmCuLlT2n+O621AF9nCjAs4BVAsSQtcWvohvlPqGC8p/1Nj3orxrLNvqTclqcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fygo.io;
	spf=pass smtp.mailfrom=fygo.io;
	dkim=pass header.d=fygo.io header.i=@fygo.io header.a=rsa-sha256 header.s=lark2612080907 header.b=oiYXhnbK;
	arc=none smtp.remote-ip=209.127.231.48
Received: from va-2-48.ptr.blmpb.com (va-2-48.ptr.blmpb.com [209.127.231.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9579606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 05:32:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9579606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fygo.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fygo.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fygo.io header.i=@fygo.io header.a=rsa-sha256 header.s=lark2612080907 header.b=oiYXhnbK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=lark2612080907; d=fygo.io; t=1797917540; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=lYqGekKtt6k+z90nQVaPMM4wJXwi349P/KpwmcDDt/s=;
 b=oiYXhnbKhqulwLzMf43WBBNip9QBPzASEdf8n/qAtdzcU79H00tPqSZTnMpHn15X3QCZgw
 0rOZ86Z0Sxv0rapJQx0E0Nhc1QRf6Y1M63xT3NSaby4Sf3hUMIytsVGxS2oraCSPZ8hbm8
 vfhy4bcJ3eqmCHLFHE3sMDBhAJx5J7oUiV/oDc56C9MuGzJcJv9TdVJPN5sOWPGNKJmNG+
 QMSyOVxaOsc2BTByDj7G8FjJsBhi+7Pbs742dwyISiJbPOWPLep52jTcSHK2PjMbMvgn4x
 1rnFuDuPNUBnOZJlrMGdyxJG+mE+zL+feef0JRTRYpWMj8fPPiq9VaOpMWljZA==
Cc: "Alan Huang" <mmpgouride@gmail.com>, 
	"Kent Overstreet" <kent.overstreet@linux.dev>, 
	<linux-bcache@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] bcache: replace smp_mb__{before,after}_atomic() with smp_mb() in btree.c
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Received: from smtpclient.apple ([120.245.64.245]) by smtp.larksuite.com with ESMTPS; Tue, 22 Dec 2026 05:32:18 +0000
In-Reply-To: <179790806014.1290947.13062923609123772621@otcaix.iscas.ac.cn>
References: <179784542788.438758.17042713057077932918@otcaix.iscas.ac.cn> <4696E313-35D9-4A88-B9E9-28265986AF8D@gmail.com> <179790806014.1290947.13062923609123772621@otcaix.iscas.ac.cn>
From: "Coly Li" <colyli@fygo.io>
Date: Tue, 22 Dec 2026 13:32:05 +0800
X-Lms-Return-Path: <lba+26b2a0b63+9eb3d1+vger.kernel.org+colyli@fygo.io>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
To: "Yang Wang" <wangyang25@otcaix.iscas.ac.cn>
Message-Id: <410E84AC-7B8B-443E-AF0B-6A10249C45FA@fygo.io>
Content-Transfer-Encoding: quoted-printable
X-Original-From: Coly Li <colyli@fygo.io>

Hi Yang,

> 2026=E5=B9=B412=E6=9C=8822=E6=97=A5 10:54=EF=BC=8CYang Wang <wangyang25@o=
tcaix.iscas.ac.cn> =E5=86=99=E9=81=93=EF=BC=9A
>=20
> Hi Alan,
>=20
> Thanks for checking. You are right: check_state.enough is only an
> advisory early-stop hint when spawning extra check threads and is not
> paired with any dependent memory accesses, so smp_mb() is not needed.
>=20


Yes, this is a hint of try best effort. It is not about correctness.


> Please disregard and drop this patch. I can send a cleanup removing the
> misleading smp_mb__{before,after}_atomic() calls and comments if you
> think that is worthwhile.

Don=E2=80=99t waste your time on this point. You can help to check other bc=
ache code,
we do need such helps.

Thanks.

Coly Li
