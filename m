Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919460;
	b=AW3fT+k2N8kYrUnDAMQZNe6tw1zQNSG1sDS/K+kgIsuZgmbZkYlRBKXq3ZZoH61xZtk2
	 YqI6vHotFIk8Cgwx6l4LBWMxZsjZMR9Ez7CK8tK7/g3FUEo5z8orW+qBmhIKvE0DMUSUq
	 48UJnEmvjYrGiQwhdJ3imk3j8PAN0BhKJUUG/rePBmu2YDIhoabvQWm/LahwBhENwPlhG
	 5F9KYXy3dFSc4/byTVqu8qJxqt6mMLafpcLu2glsj642q8FVYjpQ6xz6F4mrsn9nWX83F
	 v2QNMgmd8nofa7tEiim1aFJEJEjAZeEbaAzLhLiHB3W4Z1L6JLmb+GCZCghKnwz/UgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919460;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=W/DbzrJ0Nfzn/aIi7onvrdTPs3R72SzKCRXraMSFe9k=;
	b=Q60Jmpqd93piVQFIJduc3l/ZAmYab2vzxAN49eRnMwQDUVo8dY7nMNt+om3CKchenWFv
	 6D6hsZUXXwoinLElwPjV31w6plgip9kjh0VYcPQRFqe2uijP6RuTsKKW4VouSBIEEm2pG
	 /REuFJvWQpe6R0dfoQlebtsKVmVpGLG/B2JpIiMhM6QXVKU1G8hOKUDF0/UlDvVHCosoS
	 08JHYIR6GZmTecajnYW7s8JF6x0bGhEGeu9j6dZzdwoCHE0+XczqJJX5qBqvmwlfPzSPx
	 Py4Djyg3l5CCxG59WPr2xyTWoHcl9XDay47boxJXaIcDYef70tSn0aCCF3r8Xp0URJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=AtNCr+6W;
	arc=none smtp.remote-ip=212.227.17.21
Received: from mout.gmx.net (mout.gmx.net [212.227.17.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5DE2606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:17:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5DE2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=AtNCr+6W
DKIM2-Signature:  i=1; m=1; t=1796919457;
 mf=PGRlbGxlckBnbXguZGU+;
 rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
 d=gmx.de;
 s=s31663417:rsa-sha256:BhtjHU0IX4Ms2bpMaNzwVABGv/te
   qV7bXNmFKdy9RwiprKFR5bkkWtmqHiqUPFWShTcX+L8ChbQMBuO6IDAx8M2+RbUk+4pPpgAXDoP
   IR+9Fd+S3Uzyq8JltB4xzdL4zcGFmO4U4xA3PYQHIFoFGkhBfspM6qeV1saS6EZ/YIDVEC1FIX1
   REadgzjky0aeKId+8Eo+ZPKbGXV6yoTsi2BtfEE3MSZ1WtcoOd8ZBWBzA2U2P67fisO9O24bMc3
   /HLsnEr+b+OE95HR9Br/sOi4F3CDKvkTWloOb8Vi7CqWMnD3RSEJm+NqGHgaFw7ATEgSuhEbrMo
   oxXvFXVK8rvoRQ==;
Message-Instance:  m=1;
 h=sha256:
   q2OnxThp3KCWGd2GS0PiJYah6vizGRqXb7Xr4CXDsas=:
   BzFCOsxrxRp4UrK1ywS/lzDY/ZTqcf+NXva7d9xy300=,
  sha512:
   2KdxQB/HIZL1nuJzuc6RfLTIyrkHxkOsKmOnTsBBOAlqRTHfK4V8EAWMifOsyhqwR2wxwjwuqo2gHqAEnA10IQ==:
   KmEEfVM1lVbttNJMZvurb7bOoPQlryC0WcTFCt+5BaRAkSNif3llPxeQTehSj5qNU6KqXfG4cOI11jWHI0xx0Q==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1796919457; x=1797524257; i=deller@gmx.de;
	bh=W/DbzrJ0Nfzn/aIi7onvrdTPs3R72SzKCRXraMSFe9k=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=AtNCr+6WTPPSLsWnVa9hWsl23Ez2H+8cnuQu4qoezQ9dkCdqvusWEsCxh8fdNE4R
	 Q6sLWVZc742cg0F4QJ/vOlordcZFpXwZ2/TFdpUMVYupsBmU7EeYPThBZJYjpw2cP
	 kBpHcoNApRUOOMGygYoxDaakPaE5fcazCn1cV7VjS7xg+18GJ/iexId7/aPKjNKjz
	 UAr2bulaO5xmtiTEv7C6DF3t3EoKrmXEeWgzxKuVp9iKl0rd775kBHPGIGIpQGoim
	 KndZUKnm6bDaro6kb8BbZcnhKibtT/OAIw2+LnNyPVXCh/rVgt1bN6cjb/Li8FqcD
	 H7ylYi1j4K3t3h+YBA==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx105
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MGyxX-1xfppa0Z2h-00C5GO; Thu, 10
 Dec 2026 17:17:37 +0100
Message-ID: <cf73e7f9-eb43-4c49-b2e7-cd3390b2d933@gmx.de>
Date: Thu, 10 Dec 2026 17:17:35 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: linux-next: manual merge of the efi tree with the fbdev tree
To: Mark Brown <broonie@kernel.org>, Ard Biesheuvel <ardb@kernel.org>,
 Mikhail Rudenko <xyzzy@yandex-team.ru>
Cc: Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
 Linux Next Mailing List <linux-next@vger.kernel.org>
References: <axrCiQ5R1gyLI4RT@sirena.org.uk>
From: Helge Deller <deller@gmx.de>
Content-Language: en-US
Autocrypt: addr=deller@gmx.de; keydata=
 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
In-Reply-To: <axrCiQ5R1gyLI4RT@sirena.org.uk>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:7tKqMcMqq3YLZgKOHczGUf3fwn+/NHx2lw0hiiGop/3ulxqCQgZ
 BcmDAy8685U1E/b5kjsYIUKnjrjyUjtjY1aUNT3jQEkOnb+hq5eFOVoYv0YKY/8/eK/MbEt
 2ItiwunrpVqk433wRUb34IAzBDpC76X3p6GoKcpyaSvo19JNNcZ+aOYUWOh23P7IlIvixWv
 9reHMhRD/zQg1PzE8CttA==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:jnmk/+bJ/Rc=;bIaI/KM5DQ0mGTynO7W6lFu7ztz
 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
 ==

On 12/10/26 16:17, Mark Brown wrote:
> Today's linux-next merge of the efi tree got conflicts in:
>=20
>    drivers/firmware/efi/earlycon.c
>    include/linux/efi.h
>=20
> between commit:
>=20
>    bdf5b55387ed3 ("video: aperture: hand off EFI earlycon on aperture ac=
kquisition")
>=20
> from the fbdev tree and commit:
>=20
>    b95189484f932 ("Revert "efi: earlycon: Reprobe after parsing config t=
ables"")
>=20
> from the efi tree.

I've just dropped the two Mikhail Rudenko's EFI patches from the fbdev tre=
e,
so this conflict should be resolved now.

Mikhail, since you will send a v3 version of your patch series, I suggest
those should be included in the EFI git tree instead of the fbdev tree.

Helge
