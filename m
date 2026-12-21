Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797860611;
	b=P9ptjV6nwCPhy2doLjAGFe+s4xpIqdTwdeN1J5j7/64x6hIYydpw6QAbLmyZq7LhOEcC
	 l1mtgTevY66poYVCbB7AnE9OolDDVNWgu81LGSXUMA/E2Sed3qpZZ7R9mi74ImJxXndsC
	 Yie3O/pO+btJpWctkWhbKkhskoRtUtnAi2F0AV+s+WSKfGlahdTMIiApjZmLN86gcSaH5
	 PrIQEGCf2zn1PXp0fTJ3W2lKENspxKb4/E4czSClymKXhTCAhfp4KaW/XQ/UcWVV4rY9A
	 w/rslIQbWCbqhmBNs7I8QopixNB1q71EF/SK3IJfQOSY9kgaMHwprieD9tb/ozA0EjA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860611;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Nj/un18nOWXeQRj+FaV/wFrFNz8lxxDvf2xzlxE/FHE=;
	b=1wJffmM6007xIAM07nSLzPQcXDVhbP8gDNuuPLVnlbDwrP3q3cey38k2aFJEqRgp1c6w
	 8d04Bt4vWG/fHtcG61J7fSNI3w6Qt+QpZl5DRNmMiroupJOcp/Gp6M0R8u/VR9yv2YLRT
	 w/tEW09lNoLMVDXDLBlZjEHG3g/EH2rU3bvcjKfj7k+SLRESBdkVGXXLpKiEi0Kg+gCW5
	 v3AhVcEp7NQf4Cqk/fd3afRLFDpVbx1TkuqgZOsmwot0bmLdLk2XB9PO8I64S2nuBu+rc
	 OrqryD9RgLLThMzWFvWa2cScZAQ8ieNl+0Jbq4lMp7P0w8grNtK2hLJ3eq/QeKJmS+w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=fireburn.co.uk;
	spf=none smtp.mailfrom=fireburn.co.uk;
	dkim=pass header.d=fireburn-co-uk.20260707.gappssmtp.com header.i=@fireburn-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=j9nLOqB5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 648F9606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:43:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 648F9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=fireburn.co.uk
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=fireburn.co.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fireburn-co-uk.20260707.gappssmtp.com header.i=@fireburn-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=j9nLOqB5
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b83df6b9baso1984192a91.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 05:43:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797860611; cv=none;
        d=google.com; s=arc-20260327;
        b=azpLkl9E1b0XWMS4CIeXo+JcTsBCIScziBwnHfA19DGoGXVj2g55J3eIq67VRBn4J7
         M+Hpq/J5O8AUbndYKI8OEmXEin3jBMIDHSNeNhE6pokqeix9SGl/tiMn1J+NyBsHP/1z
         409mFqI8wGOyIlQMkGzpZ2PzuDnqqQ7IXpYh4YJXFalhw/u3Wm/UUUJfmpJGf4jgJJ6/
         mXin4UrKkSt2DXxugdxg9nMJDAGSfbOe80ecvj9p58un3HtZM8ebe0UM1OvKB2BebTUb
         YiiOTKTAosTR5PJjiSQr6vk7AOhV3m5KdFZeSWHkjRjcjECJt5sLbeNGBOeADX3jVwqD
         pAug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Nj/un18nOWXeQRj+FaV/wFrFNz8lxxDvf2xzlxE/FHE=;
        fh=7oW3lb1Dw05TR2YPURScUq4mrWqMjpYdvyllXneqL+U=;
        b=jO3SuhnJqgMB1E9udbEOnecYuj3Hvra/2JE12gWDMpZ1VTWocToM7pMkUQjJO7EtHb
         dzLraxT0SiOq6c4cclgLiVn4sj3fPYEk0K1XMF6fd3llC6wRXqv634uwnea09Je6Z9wQ
         aSWfvub52uBubk0+MUbWXzUKAF+aRMAhdQufJIWbsv4j2ssdPkyT38IVq6rVEjQLUmo9
         N0mVW029R145VosuXgrHyZUb6f2BlyN2slTtnp7xRw7TmFqmljGX4dvcBZTylbG/viVH
         tRXKbC+/ITMs4h9kg1CBISww94oIlnvvQRBJLGD9kJQOBfaoFE3wUAy4OomsFpNlwtEu
         1TWQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fireburn-co-uk.20260707.gappssmtp.com; s=20260707; t=1797860611; x=1798465411; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Nj/un18nOWXeQRj+FaV/wFrFNz8lxxDvf2xzlxE/FHE=;
        b=j9nLOqB5h0g8EJDx3PUqn7p02GICZFXiWtY0BE4Gt4MVrmcSszUnHeGTmuitKFBVVy
         sReW6ANsGUK30C8oygVLQvsAcZvKZcxUXHKHwNIMR3vmSFeXaDENXjDGnk18mgWZIIbi
         d3KqhYy92r82pPo2iQA+KydeTMNVe2GFC3FwjDdKz3YKb7ZL0zCJcHcgpVVlOfnml+v5
         Dk7407GkRTmodL/1RM04KYWbrKPUdJxT4eHFxAEvqFvOYJkCqUqS9EGubjsY4Uc2jTFB
         ERfHYW45t97JkOCSKMSkUHRjgEXx1bfqIV7phtB0jitA7xJyEpHZNvOx82aAhD42l/3Q
         b4Cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860611; x=1798465411;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Nj/un18nOWXeQRj+FaV/wFrFNz8lxxDvf2xzlxE/FHE=;
        b=HgqecEetCmwqbpAXFs2aQDAhz+n8Wko6FoMXGvPL6EZ9L4yZPPH3UVuJkgt8i/IJhP
         4ILgK4k/7rH5OeufShrP+HNtxxCS5NKwitjbz0AhEnzektMmZnj7vOsadajYQWnhFTfB
         /k4dWFUtcw3ARxOASQmL+NzWGksuQCJbj+vagjwFBVh9VoeWt96Zewms+dQ74BSkLnXf
         wSJSqeKkR0tBIUd4A+g2hTJ2ZolMJNXosixgUz7jUD/5pTekW+hbqCrZhSriJbRs9+LR
         6Kvupz1ldY80V9/PjLSqT/V/uws30BTr5uYSqOvJEkH4lYNgjTIJCPPub1Fx/4Wrowxi
         DS6g==
X-Forwarded-Encrypted: i=1; AL+hErGIHxI3jIS7hHk73KyRUIci3mspi/g28B0bph7fh964cbODAEa5ykkA1/5zxPVLyjeZqBYTDOImP6zR4Lk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGnCxr743xtOLFctm3e6K/BcblNfeyGBLQ2Zf1bv5U1EaBd36yB
	sZDra8T1Dkl9D0tw12QDE/y0LWxrEY0KG7F4694Cyx0fBhJXsVrlGNOmfB3GaupDPeOxxQbwYJM
	n/C1ieyYceK9RG7hf1yhGj0tr5DBioZ45JN7BhE2U
X-Gm-Gg: AZFdTZdJ541jZo9uKJHJRaVFeouPEtfYXpO8QCymAjQDgib8P4lwsGAM25iwwrakEZz
	WRbMHQXhgszhy7lWVFowPNGvrf2S7E6nlv3s+0Q6lsREYgWzvjUkTok3ns/m/E6jZW1U4Uddfnb
	5v+lhGN1I7Q6dAPtdEqen83+XySF2mErek+HP0I7Rzr4ThEK2LPEG+KCk11o1hqkcA+V3Oa8qIr
	F00V32I23I8LEqDZeqWCGf8huXG4jGAqUOcrwqfCdjm7tchED7pL8MfSvwZGVaX7JVH1IBWhAkc
	xyynt/tmdoFECQGH0KNY/dY2XT+KrH/v8zOUUMn8mVlkK8QhoGeKZu/3GwbBm3o8Ny7tMG1+1g4
	iujBjLkzLtza9sSvCfblJ29/6WILuuxESZkXZX9lKyLp8cOAzJmyX5tyrRXYCPQiTYtN/2j6FST
	BJi/wqRZShdDjD7suvEF8wMvGOUh3LyFeGAQwoURs/AWYYfr3I
X-Received: by 2002:a17:90b:4c8e:b0:3b9:ba40:2815 with SMTP id
 98e67ed59e1d1-3b9ba402881mr5551624a91.53.1797860609967; Mon, 21 Dec 2026
 05:43:29 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <bab6715232584f339b9bebc635bc139f@jakemp.com> <4f52a2b91dce45d7854230807cc67ed2@jakemp.com>
 <CAHbf0-E5pRA0b_ryB8rHAdMO7oFbQ2NLcd=fpMJisK1Cy39iJg@mail.gmail.com>
 <d342a123950f4510bb06c583678066ea@jakemp.com> <CAHbf0-HH+r47O_FY2-5+pGn4y+SCM=B0xnqEUEK4-+YZ4eMb8Q@mail.gmail.com>
In-Reply-To: <CAHbf0-HH+r47O_FY2-5+pGn4y+SCM=B0xnqEUEK4-+YZ4eMb8Q@mail.gmail.com>
From: Mike Lothian <mike@fireburn.co.uk>
Date: Mon, 21 Dec 2026 13:43:18 +0000
X-Gm-Features: Aa3M54qeMZfnCG45XCmEOfvnxLDq1qufAscog_bS_du99snBCtrK5TEWirL7k0Y
Message-ID: <CAHbf0-F=v3P5XdutjGynovMSYd569idfAqLSnyoz==ADW+BZ-Q@mail.gmail.com>
Subject: Re: Vino Driver - J A Kemp Ref: K41139GB JGL/CKS [JAK-DMS.FID7490692]
To: Andrew.Bateman@synaptics.com, rahul.patel@synaptics.com, 
	eric.stauffer@synaptics.com, neeta.shenoy@synaptics.com, 
	munjal.shah@synaptics.com
Cc: Michal.Lukaszek@synaptics.com, yiming.shen@synaptics.com, 
	chiaki.ishii@jp.synaptics.com, ipdocs@synaptics.com, cso@jakemp.com, 
	JLeeming@jakemp.com, hassane.el-khoury@onsemi.com, Krystal.Heaton@onsemi.com, 
	investor@onsemi.com, jzb@lwn.net, gregkh@linuxfoundation.org, 
	airlied@gmail.com, emeintzer@openinventionnetwork.com, 
	kbergelt@openinventionnetwork.com, rgostanian@openinventionnetwork.com, 
	raffi@openinventionnetwork.com, rebeccarumbul@rustfoundation.org, 
	dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi all

I'm disappointed to have heard nothing in response to my email of 4
December. The deadline of Friday 18 December has now passed

I've noted that the IPO register shows DisplayLink (UK) Limited's
address for service on both GB2484736 and GB2485613 was changed to J A
Kemp LLP on 17 December, notified on 11 December

As I said I would, I've filed requests today with the UK Intellectual
Property Office for opinions under section 74A of the Patents Act 1977
on the validity of both patents, on novelty and inventive step

The offer in my last email still stands. A written commitment not to
pursue Vino, or the people who develop and use it, under these two
patents would let me withdraw both requests and get back to improving
the driver

I'll publish the redacted filings at https://vino.fireburn.co.uk

Cheers

Mike


On Fri, 4 Dec 2026 at 18:38, Mike Lothian <mike@fireburn.co.uk> wrote:
>
> Hi Synaptics
>
> I'm writing to ask you to reconsider your position on Vino before I start=
 challenging your patents
>
> You've made it clear you won't license GB2484736 and GB2485613, the two p=
atents you say Vino infringes. I don't believe either of them are valid, an=
d I'm preparing to challenge both at the UK Intellectual Property Office
>
> Before I do that, I'm giving you one final chance to let Vino go ahead in=
 full
>
> In my opinion Vino adds value to your products. It lets people use the Di=
splayLink docks they've already bought on Linux, natively, without an out-o=
f-tree driver. That sells your hardware, it doesn't compete with it
>
> It doesn't give your competitors anything they couldn't get for themselve=
s. Anyone with a dock and a USB analyser could do what I've done, and Vino =
only talks to your hardware
>
> It would also stop the damage being done to your reputation in the open-s=
ource world, which judging by the coverage on LWN and Phoronix, and their c=
omments, it's already been considerable
>
> Please think about what's at stake. If the two patents are revoked, they'=
re gone for everyone, not just for me. In my view that alone would "eviscer=
ate" the competitive edge they're meant to protect. Letting a hobbyist's op=
en-source driver go ahead costs you far less
>
> As for your demands for $25,000, rising by $25,000 every week, I don't be=
lieve they would be legal or enforceable here in the UK. But I'd much rathe=
r get back to improving Vino than spend my time on a court case, and I expe=
ct you'd rather not have one either
>
> With onsemi's acquisition due to complete next year, this seems like a go=
od moment to reset your relationship with the Linux community
>
> All I'm asking for is a written commitment that Synaptics won't pursue Vi=
no, or the people who develop and use it, under these two patents, for exam=
ple a royalty-free licence or a covenant not to sue
>
> If I haven't heard from you by Friday 18 December, I'll go ahead with the=
 challenge
>
> The story so far is at https://vino.fireburn.co.uk. The code is back up a=
t https://github.com/FireBurn/Vino, with a full kernel tree on the vino bra=
nch at https://github.com/FireBurn/linux/tree/vino. Most of the driver is t=
here. The only parts I've held back are the bits you've taken issue with
>
> Cheers
>
> Mike
>
> On Wed, Oct 14, 2026 03:58 PM, Clive So <cso@jakemp.com> wrote:
>>
>> Dear Mr Lothian
>>
>> Thank you for your prompt reply.
>>
>> Yours sincerely
>>
>> Clive So
>>
>>
>> Clive So
>> Partner, European and UK Patent Attorney
>> UPC Representative
>> For J A Kemp LLP
>>
>> DD:+44 20 3077 8659
>> T: +44 20 3077 8600
>> E: cso@jakemp.com
>> W: jakemp.com
>>
>> J A Kemp LLP
>> 80 Turnmill Street
>> London
>> EC1M 5QU
>>
>>
>>
>> -----Original Message-----
>> From: Mike Lothian <mike@fireburn.co.uk>
>> Sent: 14 October 2026 12:20
>> To: Clive So <cso@jakemp.com>
>> Cc: chiaki.ishii@jp.synaptics.com; ipdocs@synaptics.com; yiming.shen@syn=
aptics.com; Andrew.Bateman@synaptics.com; John Leeming <JLeeming@jakemp.com=
>; dri-devel@lists.freedesktop.org; gregkh@linuxfoundation.org; emeintzer@o=
peninventionnetwork.com; kbergelt@openinventionnetwork.com; rgostanian@open=
inventionnetwork.com; raffi@openinventionnetwork.com; airlied@gmail.com; Li=
nux Kernel Mailing List <linux-kernel@vger.kernel.org>
>> Subject: RE: Vino Driver - J A Kemp Ref: K41139GB JGL/CKS [JAK-DMS.FID74=
90692]
>>
>> Dear Mr So
>>
>> Vino Driver - Your Ref: K41139GB JGL/CKS
>>
>> I acknowledge receipt of your letter of 14 October 2026 and the copies
>> of GB2484736 and GB2485613.
>>
>> I am an individual hobbyist developer and I am not legally
>> represented. I set out my position briefly below. I do not accept that
>> any act of mine infringes either patent, and all my rights are
>> reserved
>>
>> 1. Domicile
>>
>> I am domiciled in Scotland, not England and Wales. Under Schedule 4 to
>> the Civil Jurisdiction and Judgments Act 1982, a person domiciled in
>> Scotland is to be sued in Scotland. I would therefore expect any
>> proceedings your client may contemplate against me to be brought in
>> the Court of Session, and I would contest any attempt to bring them
>> elsewhere
>>
>> 2. Validity
>>
>> Your letter states that it is irrelevant whether the inventions are
>> "easy" or familiar so long as the patents remain in force. I do not
>> agree. Invalidity is a complete defence to an infringement claim
>> (section 74(1)(a) of the Patents Act 1977), and any claim would be met
>> with a counterclaim for revocation under section 72
>>
>> The UK IPO's own Section 17 search reports are instructive:
>>
>> - GB1017882.0 (GB2484736), search dated 22 February 2011: seven
>> documents (EP1975916, US2009/074052, EP0653727, WO99/57908,
>> JP2002135593, US7197190 and US2008/049041) were each cited as category
>> X against claims 1-4 and 6-9 as filed.
>>
>> - GB1019766.3 (GB2485613), search dated 22 March 2011: six documents
>> (EP0847203, US2006/0130103, WO98/26606, EP0782345, US2008/0298463 and
>> US6088395) were each cited as category X against every claim as filed,
>> claims 1-10.
>>
>> In both cases the independent claims as filed contained no network or
>> transport limitation. The claims were granted only after being amended
>> to add delivery of the display data over a "general-purpose data
>> network" (and, for GB2485613, a "transport protocol" with an
>> "unpackaging" step). That added feature was not new. The patents' own
>> description admits that connecting an additional display to a computer
>> over USB was already common practice. It was also disclosed well
>> before the 2010 filing dates, for example in the RFB/VNC protocol
>> specification (January 1998), which delivers position-tagged
>> rectangular framebuffer updates over "any reliable transport". Prior
>> art not considered during prosecution also discloses the
>> compressed-frame-buffer and Haar-coded tile features, including
>> US5835082 (priority 1994) and US6272180 (priority 1997). I have a
>> fuller analysis and will rely on it if necessary
>>
>> I would add that the methods claimed are performed by the display
>> control device itself, i.e. your client's own DisplayLink hardware,
>> purchased lawfully by its users
>>
>> 3. Open Invention Network
>>
>> Synaptics Incorporated is an OIN licensee, and I am also an OIN
>> licensee (since 17/08/2026). I understand your client takes the
>> position that the OIN licence does not extend to the DisplayLink
>> patents. The OIN licence defines "Affiliate" as any person that "now
>> or in the future" is a Subsidiary of the licensee, and "Your Patents"
>> as patents under which the licensee "or any of Your Affiliates" has at
>> any time during the Capture Period the right to grant licences.
>> DisplayLink became part of Synaptics in July 2020. Please identify the
>> specific provision, or any Limitation Election made by your client
>> (with its date), on which your client relies to exclude these patents
>>
>> Finally, I note your letter makes no specific request of me other than
>> acknowledgment of receipt. If your client has a specific proposal, I
>> remain open to discussing a sensible resolution, as I have said to
>> your client previously
>>
>> Yours sincerely
>>
>> Mike Lothian
>>
>>
>> On Wed, 14 Oct 2026 at 11:22, Clive So <cso@jakemp.com> wrote:
>> >
>> > Dear Mr Lothian
>> >
>> >
>> >
>> > Copies of the two patents mentioned in my letter below were missing =
=E2=80=93 these are now attached.
>> >
>> >
>> >
>> > Yours sincerely
>> >
>> >
>> >
>> > Clive So
>> >
>> >
>> >
>> > Clive So
>> > Partner, European and UK Patent Attorney
>> > UPC Representative
>> > For J A Kemp LLP
>> >
>> >
>> >
>> > DD: +44 20 3077 8659
>> > T: +44 20 3077 8600
>> > E: cso@jakemp.com
>> > W:jakemp.com J A Kemp LLP
>> > 80 Turnmill Street
>> > London
>> > EC1M 5QU
>> >
>> >
>> >
>> >
>> > From: Clive So
>> > Sent: 14 October 2026 11:16
>> > To: 'mike@fireburn.co.uk' <mike@fireburn.co.uk>
>> > Cc: 'chiaki.ishii@jp.synaptics.com' <chiaki.ishii@jp.synaptics.com>; '=
ipdocs@synaptics.com' <ipdocs@synaptics.com>; 'yiming.shen@synaptics.com' <=
yiming.shen@synaptics.com>; 'Andrew.Bateman@synaptics.com' <Andrew.Bateman@=
synaptics.com>; John Leeming <jleeming@jakemp.com>
>> > Subject: Vino Driver - J A Kemp Ref: K41139GB JGL/CKS [JAK-DMS.FID7490=
692]
>> >
>> >
>> >
>> > Dear Mr Lothian
>> >
>> >
>> >
>> > Vino Driver
>> >
>> > Our Ref: K41139GB JGL/CKS
>> >
>> > Please find attached our letter concerning your Vino Driver project.
>> >
>> >
>> >
>> > Kindly acknowledge receipt.
>> >
>> >
>> > Yours sincerely
>> >
>> >
>> >
>> > Clive So
>> >
>> > J A Kemp LLP is a Limited Liability Partnership, registered in England=
 and Wales (registered number OC427581) and regulated by IPReg. Our registe=
red office is at 80 Turnmill Street, London EC1M 5QU, UK. Our use of the wo=
rd =E2=80=98partner=E2=80=99 refers to a member of J A Kemp LLP. This email=
 and any earlier email in this chain, including any attachments, are confid=
ential and may be subject to legal professional privilege. We do not author=
ise reading, copying or use by anyone other than the intended recipient. If=
 you have received any emails from J A Kemp in error, please do not copy or=
 disclose them but email us immediately at mail@jakemp.com or telephone us =
on + 44 20 3077 8600.
>> >
>> >
>> J A Kemp LLP is a Limited Liability Partnership, registered in England a=
nd Wales (registered number OC427581) and regulated by IPReg. Our registere=
d office is at 80 Turnmill Street, London EC1M 5QU, UK. Our use of the word=
 =E2=80=98partner=E2=80=99 refers to a member of J A Kemp LLP. This email a=
nd any earlier email in this chain, including any attachments, are confiden=
tial and may be subject to legal professional privilege. We do not authoris=
e reading, copying or use by anyone other than the intended recipient. If y=
ou have received any emails from J A Kemp in error, please do not copy or d=
isclose them but email us immediately at mail@jakemp.com or telephone us on=
 + 44 20 3077 8600.
>>
>>
