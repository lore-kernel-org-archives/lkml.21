Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797072810;
	b=mTjd2uNUVFYA2+bWkKYrfg5XLOVJOoWegRE0pszSpCVwZhKr5KrrVMdJlURxzK3kG6qz
	 oFquINWRwh6Poi9k7iaJQwkSrPZemyR6k3qMWIK16AGXRnQnGL4FWRbICDiDZX9nF1wa1
	 DWTTKJW5vpz9rlsYyy/zlO5Z99iWRoUuZr+gqlI/gnW/z/PwyEk1NsEYETiDkOFnIhci6
	 bdzTJgzQN4BR/uxD1AqkiDCPTM6ddz7K5YXy2aUeijpjPl7vHvr6+FXULitMSHGxK5IAU
	 6jr6WxY3UpQKPeqpoZhG/Q/UXW+5g2XwCNoueJZClZMRw8gQbrVmC+Tiue6ePFYLRRQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797072810;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=DUlGizh7pnmUClTsfxOzaQ9h/wpSWPff3ggACoYjoag=;
	b=McFghupETdmcYIBK3Zg5bcUOO4zKwBFaVS67e9mbQwhgomFowMXG9cGdpOesx1zhoo+/
	 E45Y92jtEUPbPMoEBziCg/zEdD3JsLiiPX+DeQn8W937+fpJA3PbF7JvzWLFMpNLXnWa8
	 QL0UqZ4JU9T2OlkMMBJd6bUGr5Iq8VgjtZd5tfZy3xHTPIMt5y9NyE69K84GQOfU4/oAz
	 S1Tslr4N251KI+/bLRwTy2l0ptnjEcLJwnqzRVgJR6iUP2IHfZ5YUsGhN1v7s27NZb0DF
	 8AJN7fQPggdQlOVOkT3XRV+7HHN3LLFO1MO4jMV/kgsbiN7lCFzwrdnyIyg3piKoN+w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TbiVFcbe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74D0E606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 10:53:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74D0E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TbiVFcbe
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so3413369c88.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 02:53:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797072809; cv=none;
        d=google.com; s=arc-20260327;
        b=FiXMt2UuWo5PTrTRZHN68bVVNnLj+hsB/qEK+kRpsTBdMINiofHKQKOl4ZmkwOem7D
         Y/H/t3bLPN+WAWoumIsR317MW6s5iY5m9ID0kPyVvxXoWxtk93E2Jh1/mu1etAsrxdRB
         giEF+DdLLyqxPkoDhGPSLbxPuXXQ3Tz5lPv3jtE2wfWf5RcbrZ/MwrTo2XXcIaGEgNz1
         kaqkrgncqHeCS04OxgjJr/ie3cENVy9Dlu5xiiUfrHqs45VAXzmBZseQF7HPkwKp4H1B
         CKrpFjG5VGrT6oJSnQBB2MNkoE7iRsvilnyG939Ee9YMk8z9oYhaNBv7B8GSuQ0e+1np
         YbVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=DUlGizh7pnmUClTsfxOzaQ9h/wpSWPff3ggACoYjoag=;
        fh=jiWO3+2xgeYLoy8FzER6BwkNKuzovIwyU4coiGW82TY=;
        b=dSuBrgs9d81C3tdkuiLlbMNf5qatQPMcT5AleKWbqChvdnBr10d38/Ztz2DHUxch7s
         k1PveaML5qXn/5Znz3OPJ/KZMx08GfBjtt+N7Jw6n1+VPqRq0D0Xz5sFvcPWNUBTw66N
         H+78uG6mj6BEfDHJiCZevKfHEXfioW2m6XondCIX7vLMaxWKVHKb6h9Mfn69fatPIf+S
         ViH4KfgeF4RfFqTl331jdhSx7k1AinktQzs5vhWe6zdIguVUCZwDREVzasa4UOfNb5Xx
         HgHp+HjLVTEwJWodi7T+LLKi4Bu51OwAhkY9RRaoIetuPp5QbHzu9nO16MVhbitpSjDo
         6jxg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797072809; x=1797677609; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DUlGizh7pnmUClTsfxOzaQ9h/wpSWPff3ggACoYjoag=;
        b=TbiVFcbeWz3pAQ2P6YcQCDnPa97dGNb3Pk62q2IyBVX2qVDhtMruPZB0T/v4GG/36f
         MyFQ6MxWKl/as/aD6KLg3ksPtgE5d/GDWpAJmbpkGaNSr5mkQjD7voPN3Q9G/LC4JtEu
         iQKK16WEpWGehH08H2H+o2qgdd18AE7M4PxUUdEzbZDStlgaJzvaFUCnSo88ngUV2aCy
         0rmdGe9NMe7f3lu6v5ZjbzZvoUY7myjw6X7cZKq7fe/l1jr71BFfkCtg/vBLF9z1s/w1
         nYJK/DqxM/NfYBEbo5ZeCTyooiRCAJi4s6zq/zEq0c/bHu1jr/qxdg86lXmU+H2rTaoI
         tGiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797072809; x=1797677609;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DUlGizh7pnmUClTsfxOzaQ9h/wpSWPff3ggACoYjoag=;
        b=nzOSiHkOOzGDRh7cE6qUEXuALpQsFXcaBmR0xxC7rQ5rhxMkuRqY4F+HpH9cSwotCi
         3dFIUIbV6szT4ATvRZpHE86ELT6338arPqHoO+stniS7CEwRHAVPetBE41BqSZcW897+
         Rfu4GC/+rOBJGPUBbd0uuXAsZ12JdPpaa4XXWR7W4TOqXk58/6lRME1/3nkEWq4MKJgk
         C64RZ11CkHJs9PNufhcJycsxTI+z31nSfNbtVNQVbwww+NMfAHgeb7mVQMVuLP2qWn0m
         yeZveMI15S07Ih/Y1SLa9kzxS5T1eV/ItHogiy3n1yMOU2Q8paWFO+P/rOEU9ixgxeRQ
         3TcQ==
X-Forwarded-Encrypted: i=1; AL+hErHSFEF8fYC1tdp3g4yvOp2FT/FHYDfw/6qTLDfV+GvMC7D95a5so16gby7nk1IsbipebM3XqlJ+n2gtPrE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8lx+UOAdTKUzB8qTF7bhydZYvsR6ulilmxQZbZq7m2Zx1o1FNu
	yscXzqOSGpcyvE3GhS7pN+FYeLWITMp56VLmV38DO96zcAUiC//95DXARnh0Fxifet84XrCxm04
	C03KmZWBfi71idUb54ponKu+/cp5zH4M=
X-Gm-Gg: AZFdTZfr2B3Zs0QLVWxI5e4KYonkfSHAHYr9Ctan4v6kn1MIHNrFQPHX2kbAzOmgFeL
	uLbTaartNzW87tXrATlDj2yY0yI41+nSqn8gmv2qA30SyJjr01zJV7KfoYiEeEy27JoTqV137uH
	lTPngRElCIj9HGYHzf73s1k7jgYnuwQlzHxZ6/PpZb7QBxKo7EifMjcoisDALfN9TtowLXiknGy
	pS3CU1j3sc5mu1aU/ZyV6r7W7vz1bjeC0Spvn6sBqzto40YEWYeOvI1CqFE2YSHtgDNuNAxrJsa
	LI+o27nJPY8hzpLHxaNJpBdACtCaJfTdNFsU2+ZvYyLTSh0slHkiAydHgrTuYhhC1v9hoigR7zx
	oixh7evtdu+suvD+T7aeLKisn261Tg29NjrzNHqzAkvHbYBsGBFACVSrJMN8w3ZN0Ue54iD2p39
	Bt2PuOhx44xq0v5iFjrSmoDh5pK3ZG5Wzu0jaGOOzFObEGKY7P3iDtWqIDQgzq0CqsQKalyijOh
	yjoESFWIEXzLjX1ZwUcRBnNon/GRbMRsgWNOTdYcWvfghLq14z/nSXng1LbrMwQE1/x/4Lx
X-Received: by 2002:a05:701b:4c:10b0:141:5281:8a41 with SMTP id
 a92af1059eb24-1b6251901ccmr353175c88.9.1797072809380; Sat, 12 Dec 2026
 02:53:29 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261013032742.497402-1-cochcoder@proton.me> <20261029023235.1280321-1-cochcoder@proton.me>
 <20261029023235.1280321-2-cochcoder@proton.me> <7136cfd8f427b90d6d931a836e93dad5ea6164a0.1793296023.git.cochcoder@proton.me>
 <5a7311d6f4cc94931fd753e5fe0d54a2a65f631a.1793315289.git.cochcoder@proton.me>
 <282a1c09a1cf5f426d5bda333b39b3a1c3fc207b.camel@gmail.com>
 <XiL3WQgWHzF_iiLs_Hvc7z3tWgnABTsvWifshMmQpLNNZrXD0tH7BCizKQgIR2sgjygJ-Rfi1DOIUA0ph2wGVqiXNI533EBB9iTfHv-sgL0=@proton.me>
 <7036417aa17db628d7c1d4b877e10ba6b0bb5dee.camel@gmail.com>
In-Reply-To: <7036417aa17db628d7c1d4b877e10ba6b0bb5dee.camel@gmail.com>
From: "Colin 't Hart" <colinthart@gmail.com>
Date: Sat, 12 Dec 2026 11:53:17 +0100
X-Gm-Features: Aa3M54rSRkMHwg3Bd9FgMsyTniNiQzyvYxgkjkI58Q8dOE0UskAZxTH8qyFRcNM
Message-ID: <CAMon-aTHmS5fAF+JeCTftj0nyfrbNQJUQv7UqpfyXnhbXCVxiQ@mail.gmail.com>
Subject: Re: [PATCH v5 1/1] Bluetooth: btusb: support larger LE packets on
 TP-Link UB500
To: Andrea Mastellone <artu72@gmail.com>
Cc: cochcoder <cochcoder@proton.me>, linux-bluetooth@vger.kernel.org, 
	linux-kernel@vger.kernel.org, luiz.dentz@gmail.com, marcel@holtmann.org
Content-Type: text/plain; charset="UTF-8"

Hi Andreas, Kyle,

Thanks for looking into this. My AI-assisted diagnosis and report was
a bit unclear; the "good" line should read: Good: older fw 0x09a98a6b
(from the AUR rtl8761b-firmware package), zero disconnects

/Colin

On Sat, 12 Dec 2026 at 11:33, Andrea Mastellone <artu72@gmail.com> wrote:
>
>
> Hi Kyle,
>
> One more data point for when you get to this. Colin 't Hart reported
> yesterday that rtl8761bu_fw.bin 0xdfc6d922 (linux-firmware 20261124)
> makes a BLE mouse on the UB500 disconnect every 1-4 minutes with LL
> Response Timeout (0x22), while the older 0x09a98a6b is stable:
>
> https://lore.kernel.org/linux-bluetooth/CAMon-aSJKq--_0YtT3+ahOfcoLXzeqgZrdPL4VKq6Gk0a8qHoQ@mail.gmail.com/
>
> My UB500 test of v5 also ran on 0xdfc6d922. So the firmware version
> is worth recording in your N8 tests: part of what I saw (noise on
> one side, about 1.5 credits per packet) may come from the firmware
> and not only from the 27-byte buffers. I have not tried 0x09a98a6b.
>
> Colin, I added you for context: this thread is about sending LE ACL
> packets longer than the 27 bytes the UB500 reports, for hearing aid
> audio (ASHA).
>
> Thanks,
>
> Andrea
>
> On Thu, 2026-12-10 at 18:17 +0000, cochcoder wrote:
> > Hi Andrea,
> > Thanks for testing this, I only recently gotten my second N8 so I'll
> > definitely look into this on my side as well and fix it when I get
> > time.
> > Thanks,
> > Kyle
> >
> > -------- Original Message --------
> > On Thursday, 12/10/26 at 11:30 Andrea Mastellone <artu72@gmail.com>
> > wrote:
> > On Thu, 2026-10-29 at 23:08 +0000, Kyle Pepper wrote:
> > > The TP-Link UB500 (2357:0604) reports a 27-byte LE ACL packet
> > > length
> > > and
> > > eight LE packets, although its reported maximum LE TX data length
> > > is
> > > 251 bytes. The small HCI packet length fragments ASHA audio
> > > packets.
> > > Direct controller testing received 251-byte LE HCI packets intact.
> > >
> > > Set the host LE ACL MTU to the reported maximum after
> > > initialization
> > > for
> > > the observed 27/eight/eight-available/251 reports. Skip other
> > > reports
> > > without failing controller initialization.
> > >
> > > Keep the controller-reported packet count and available credits
> > > unchanged
> > > so transfers can use all eight credits. Leave BR/EDR accounting
> > > unchanged.
> > >
> > > Assisted-by: LLM
> > > Signed-off-by: Kyle Pepper <cochcoder@proton.me>
> > > ---
> > > v5:
> > > - Keep the reported eight LE packet credits instead of reducing
> > > them
> > > to
> > >   one, addressing Luiz's throughput concern.
> > > - Keep automatic MTU selection and nonfatal handling of mismatched
> > > reports.
> > >
> > > Matched 60-second single-N8 playback tests on the UB500 passed at
> > > host MTU
> > > 167/eight and 251/eight, with CLEAR listening and verified stock
> > > restoration
> > > between tests. The control had 3,236 complete audio SDUs and
> > > 3,262/3,262 HCI
> > > completions; the 251-byte setting had 3,234 SDUs and 3,260/3,260
> > > completions.
> > > Both used whole 167-byte HCI audio packets, reached three
> > > outstanding
> > > packets,
> > > returned all credits and had no socket EAGAIN or disconnection.
> > > PipeWire's
> > > actual SO_SNDBUF stayed 4608. Tests used the exact callback ported
> > > to
> > > the
> > > Arch-based ASHA 7.2.9 kernel; fresh upstream object builds run
> > > before
> > > sending.
> > >
> > > An earlier 251/eight trial sounded clear but stalled after about 40
> > > seconds
> > > of audio transmission and ended with HCI Connection Timeout (0x08),
> > > with seven
> > > completions pending. Restoration succeeded. Its cause remains
> > > unexplained;
> > > the successful comparison does not erase that failure.
> > >
> > > These are normal single-CI playback results. They do not establish
> > > eight
> > > physical 251-byte slots, mixed BR/EDR+LE capacity, bilateral
> > > recovery,
> > > exceptional congestion behavior, other firmware or long-duration
> > > reliability.
> > >
> > >  drivers/bluetooth/btusb_main.c | 16 ++++++++++++++++
> > >  1 file changed, 16 insertions(+)
> > >
> > >
> > > base-commit: 1081a6ef8f1e0661fd52eb3f878691b0b96cdff9
> > >
> > > diff --git a/drivers/bluetooth/btusb_main.c
> > > b/drivers/bluetooth/btusb_main.c
> > > index 92a78a7e6..9cc3dd240 100644
> > > --- a/drivers/bluetooth/btusb_main.c
> > > +++ b/drivers/bluetooth/btusb_main.c
> > > @@ -2972,6 +2972,19 @@ static int btusb_setup_realtek(struct
> > > hci_dev
> > > *hdev)
> > >     return ret;
> > >  }
> > >
> > > +static int btusb_ub500_post_init(struct hci_dev *hdev)
> > > +{
> > > +   if (hdev->le_mtu != 27 ||
> > > +       hdev->le_pkts != 8 || hdev->le_cnt != 8 ||
> > > +       hdev->le_max_tx_len != 251)
> > > +           return 0;
> > > +
> > > +   bt_dev_info(hdev, "LE ACL MTU 27 -> %u; LE packets 8
> > > unchanged",
> > > +               hdev->le_max_tx_len);
> > > +   hdev->le_mtu = hdev->le_max_tx_len;
> > > +   return 0;
> > > +}
> > > +
> > >  static int btusb_recv_event_realtek(struct hci_dev *hdev, struct
> > > sk_buff *skb)
> > >  {
> > >     if (skb->len >= HCI_EVENT_HDR_SIZE + 1 &&
> > > @@ -4715,6 +4728,9 @@ static int btusb_probe(struct usb_interface
> > > *intf,
> > >         (id->driver_info & BTUSB_REALTEK)) {
> > >             btrtl_set_driver_name(hdev, btusb_driver.name);
> > >             hdev->setup = btusb_setup_realtek;
> > > +           if (le16_to_cpu(data->udev->descriptor.idVendor)
> > > ==
> > > 0x2357 &&
> > > +               le16_to_cpu(data->udev->descriptor.idProduct)
> > > ==
> > > 0x0604)
> > > +                   hdev->post_init = btusb_ub500_post_init;
> > >             hdev->shutdown = btrtl_shutdown_realtek;
> > >             hdev->reset = btusb_rtl_reset;
> > >             hdev->hw_error = btusb_rtl_hw_error;
> >
> > Hi Kyle,
> >
> > I tested v5 on a UB500 with a binaural pair (Cochlear Nucleus 7 left,
> > Nucleus 8 right). On the host side the patch does what it says, but
> > with this unit the audio did not come through clean, so I cannot give
> > a Tested-by. Details below in case they help.
> >
> > Setup: Fedora 45, Linux 7.3.8 with btusb rebuilt with v5 (and my
> > bluetooth.ko with the ident-0 fix and a CE length of 3.75 ms), BlueZ
> > 5.88, PipeWire 1.6.12 with the ASHA code of master and !3234. The
> > UB500 was on a USB extension cable about 30 cm from my head, RSSI
> > -50..-56 dBm. The internal AX210 was powered off. The same devices on
> > the AX210 run at 50 packets/s per side with clean audio.
> >
> > Controller: RTL8761BU, fw 0xdfc6d922. LE Read Buffer Size returned
> > 27 x 8 and LE Read Maximum Data Length 251/251, so the patch applied:
> > "hci1: LE ACL MTU 27 -> 251; LE packets 8 unchanged".
> >
> > Results (btmon, bpftrace on the L2CAP credits, listening):
> >
> > 1. N7 + N8: every audio packet went out as one 167-byte ACL packet,
> >    so no fragmentation any more. The N8 dropped with 0x08 one second
> >    after the stream started. It was still on LE 1M, the same case as
> >    the first-stream failure I described in PipeWire !3234, so not
> >    related to this patch. The N7 ran at 50 packets/s with 50
> >    completions and 50 credits returned per second, but I heard only
> >    noise on that side.
> >
> > 2. N7 alone (1M, it has no 2M): 50/50/50 for the whole test, no
> >    expired packets, no EAGAIN. Speech was audible but very metallic.
> >
> > 3. N8 alone, moved to 2M by hand with LE Set PHY before playing: no
> >    disconnection, but only 30-34 packets/s were sent and completed
> >    (every third packet expired in PipeWire), and the N8 returned 45-
> > 51
> >    credits per second, about 1.5 credits per packet sent. On the
> > AX210
> >    credits always equal packets. Audio: a little noise, then silence.
> >
> > Also, with the UB500 the second LE connection did not come up while
> > the first was active: the N8 stayed in LE Create Connection
> > indefinitely while the N7 was connected, and connected as soon as I
> > blocked the N7.
> >
> > So the link layer looks healthy and the host no longer fragments, but
> > what reaches the devices seems damaged, and the N8 counts more L2CAP
> > PDUs than were sent. This would fit the firmware still using 27-byte
> > LE buffers for host data. I cannot see the air side, so that is only
> > a
> > guess. With more than one packet in flight, consecutive packets would
> > then overwrite each other, which could explain why two devices were
> > worse than one. Your single-N8 runs sounded clear, so firmware
> > version
> > or the number of packets in flight might make the difference. Your
> > earlier 40-second stall may be the same thing.
> >
> > Differences from your setup that could matter: my host sets a channel
> > classification (14 data channels) and a CE length of 3.75 ms, and my
> > BlueZ does not request 2M. I can repeat the tests without these, or
> > with a debug build if you have one, and I can share the captures.
> >
> > Thanks,
> >
> > Andrea
