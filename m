Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796902963;
	b=O97Xh6muWtQ81Hge1E11jG7AdzijUQ4AB2FwuCmg/yNDnmsnzlorQjjWLyKfr4vnTzL1
	 gVFDz11M6KaPByfPfG0H6OMZ43ICXHcMRZj5eULgf/MhWK1aqiRrTdrIsGztKjLzXvCIY
	 awIPfBsLqXv82tvN4rxlKr8xOnLCEfCl0D0yvMeWqgmiIkmYCvJZKZlt+X+DfhdjdZEn7
	 BXFm6ZZy4usozusux0qdybuWBrUOgY4NwP2NKA5lA5jWIBRrz6Fy44nWekbZVjvRV6xwu
	 7/laBJRAnYXkWQF+bvXFSAC4JHh6IQ+TKAY7T5ArwVOgErEO/bn0maoGNiiP0ZlJzEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796902963;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=qVPSXIc1itZpEB76ZbRQBvQ0rmV6lx9blaSDW/h5XRk=;
	b=emc53ShkT8sjBEKkR9u9AdBcJTJzdXxr3aM6ViTP687NA1SoY3YXiR9V3GXK0f27icVB
	 GrRoe/kQ1W7cVjgkj9xuNxHlVXWDGFiiWB+nC0gyMMYbWeh8aSSirK66qK8cC3AaVqzaq
	 hvpBMqprTUZdNHkyp4eDdMyqenmTWUOi0oI3OlsYtb7Z5f+7sawMxOyBAiaCnLb2pyHdI
	 hK41Z5GUBm5+ERI/9IfU8sqTWU5Dc4l017nb8URBAsi1EAMeh/5KVE5wlJubvATQYxPjD
	 S14REyuOrVJW/jhm6Do/uVVwL+ResKH8yODCjsWgthqZYhv5dwmOBAeQ2R3PGEcQlRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="N6W/lxfm";
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A7DF606A325
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:42:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A7DF606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=N6W/lxfm
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 78085C08CBA;
	Thu, 10 Dec 2026 11:42:55 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id C219C604ED;
	Thu, 10 Dec 2026 11:42:40 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id E992911ED07F6;
	Thu, 10 Dec 2026 12:42:35 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796902959; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=qVPSXIc1itZpEB76ZbRQBvQ0rmV6lx9blaSDW/h5XRk=;
	b=N6W/lxfmRS6v2Bsoyqsr+EPWJnSFDNEk3FOTHV5OQ2XIKCzITZWKuL2LdtdIAxPMGCeI4R
	l0uDZLJrpArQ9W5rNJI1EUsEd/DVpH+YjK1Kxvbed5DJlC0P/Z9emdTGNcZklMxmTnniZY
	GOGYWb8UHFnCkw2gaPRD/cQdE6Mc+HwkpXR/7oPnzkpmytGytwVhblIFeC2QcdMrSEQ2vD
	XmvqnsbAYCLjUTijs0U+Rk3/vPdFu4AXuJ7c6N+OX2pJolvoRfX7n1n2YV1c19IRznxBPM
	zOr4UKrEtGCFqaB3YvzQrqRq4sRlKzDYpk3kpUD+n8pjc1MluUGUP/SpQ4GDVw==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Kyungmin Park <kyungmin.park@samsung.com>,  Richard Weinberger
 <richard@nod.at>,  Vignesh Raghavendra <vigneshr@ti.com>,  Thomas Gleixner
 <tglx@kernel.org>,  Thomas Gleixner <tglx@cruncher.tec.linutronix.de>,
  linux-mtd@lists.infradead.org,  linux-kernel@vger.kernel.org,
  stable@vger.kernel.org
Subject: Re: [PATCH 0/2] mtd: onenand: fix OOB transfer lengths and offsets
In-Reply-To: <CADvTj4oAjDujsQOPdudwNpphkFdFrmArsoVvtst12Dz2x=nTOw@mail.gmail.com>
	(James Hilliard's message of "Thu, 10 Dec 2026 03:51:33 -0700")
References: <20261204-submit-onenand-oob-fixes-v1-v1-0-6c68634d239b@gmail.com>
	<875wx24tc9.fsf@bootlin.com>
	<CADvTj4or00hPNhWjqSELJ0OMW9aMw1tquey5XYPNMTA6sMDjgw@mail.gmail.com>
	<878q1x1lfe.fsf@bootlin.com>
	<CADvTj4oAjDujsQOPdudwNpphkFdFrmArsoVvtst12Dz2x=nTOw@mail.gmail.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Thu, 10 Dec 2026 12:42:34 +0100
Message-ID: <87o6atz7it.fsf@bootlin.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Last-TLS-Session-Version: TLSv1.3

On 10/12/2026 at 03:51:33 -07, James Hilliard <james.hilliard1@gmail.com> w=
rote:

> On Thu, Dec 10, 2026 at 3:26=E2=80=AFAM Miquel Raynal <miquel.raynal@boot=
lin.com> wrote:
>>
>> On 10/12/2026 at 02:44:47 -07, James Hilliard <james.hilliard1@gmail.com=
> wrote:
>>
>> > On Wed, Dec 9, 2026 at 3:54=E2=80=AFAM Miquel Raynal <miquel.raynal@bo=
otlin.com> wrote:
>> >>
>> >> On 04/12/2026 at 23:53:32 -07, James Hilliard <james.hilliard1@gmail.=
com> wrote:
>> >>
>> >> > A spare-only read that ends partway through its last page can copy =
more
>> >> > bytes than requested. Separately, OneNAND uses low bits of the main
>> >> > data address to select spare bytes, so a read or write can start at=
 the
>> >> > wrong position within the spare area.
>> >> >
>> >> > Limit the last read to the bytes still requested. Take the spare
>> >> > offset from the OOB request and have the bad-block marker writer pa=
ss
>> >> > its offset there as well.
>> >> >
>> >> > Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
>> >> >
>> >> > ---
>> >> > James Hilliard (2):
>> >> >       mtd: onenand: limit the last spare-area read to the remaining=
 bytes
>> >> >       mtd: onenand: take the spare-area column from the OOB request
>> >> >
>> >> >  drivers/mtd/nand/onenand/onenand_base.c | 130 ++++++++++----------=
------------
>> >> >  1 file changed, 40 insertions(+), 90 deletions(-)
>> >> > ---
>> >> > base-commit: 4e5457fcbc14d21e7c004c3159e78fc63838029e
>> >> > base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/mtd/linux.=
git mtd/next
>> >> > change-id: 20261204-submit-onenand-oob-fixes-v1-10db347cf4bc
>> >>
>> >> Prerequisites are not relevant. The onenand patch set should be
>> >> independent. Please base all your series on nand/next or mtd/next, not
>> >> on your other series. Otherwise when I apply them it creates an absol=
ute
>> >> mess and a lot of conflicts. Order and pace the submissions if needed.
>> >
>> > I based these two OneNAND patches directly on 4e5457fcbc14, which was
>> > the tip of mtd/next when I posted them. Neither patch depends on the
>> > mtdchar series or any other series.
>> >
>> > I rechecked both patches from lore. They apply cleanly, in order, to
>> > nand/next at 91d67e9cb907 and to mtd/next at 921ae7b784ed, with no
>> > other patches needed first.
>>
>> I don't know, they pulled many of you other patches. The dependencies
>> need fixing. You can maybe retry since I updated the tip. You probably
>> don't need deps at all in this case actually.
>
> I'm confused, none of the metadata specifies any prerequisites in
> this series at all. I double checked this applies, the metadata format
> is slightly different here since I'm using a pre-release b4 but none
> of what is specified here is a dependency and should work fine in
> older b4 versions.
>
> When specifying a dependency in b4 you would see tags like these:
> prerequisite-change-id
> prerequisite-message-id
> prerequisite-patch-id

I use 0.14.3. No idea why it pulled those other patches.
