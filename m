Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796475878;
	b=pHZaI22JgU1uppGnazFkeVslj4S1jmt3S9LzBBz+INbn+rok6GrSsS0j/EsesaaktCpP
	 DRZ1XLJ0KZs+X+i/YckW0sLfzdIIypeRLXj9EAlJ//hd2QU5u2ekY79P/e2ZSVznFQOXM
	 4X3b29LOfe9EaedSyt9MqxUQm4AmuUEsrC3z+nVLG31MLgHgUUnrIxvwXpguEEXeT2sqN
	 /gCIAzXnj2nOh9AcBb1JKSuOSb5YHAPTOsrDvnuWvma2mdZLX5khMfHNJqrdJyBWIcQkJ
	 n31vZHZJxDjSkU367HPtbQqP3jQIDJN6Lvm6fc53utExClZeC4Nt9FSVZAgkINUmULA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796475878;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=3e8q1IC0rz/t0jxXk+LH0y+BT3bIYrUtNyzilpqC8lU=;
	b=pj8m1WyHq+fw0D+KEB0OHjoQb62FgtuBMOEhOSB8Mt1I3aD+YLwOgAnl9QRA4vSvgjP1
	 S0poEOovF5EMvZvGP5L6XrSx7vJysa+6YxXmHfmGQEEMXicBUYcYls22RV5cSE7Vdiud4
	 f/uY3gt2aQ5naaG3ZcCXqTguOqj0uSN4Vzfnff6c1615Vm2pgsqaXp1NjTUWPvCnM8t3g
	 CkRvPfPrr0PymN10K2oDogOtXcICHS9bojRGfyeCioGeqzozTSXeNKRnoMlVPo4wRWl1j
	 JzdClMUd2AQ+dZI1OEQhM3DhQ+9N+QIN6eupwgSkIDJlhWiGAFFVccJpRET2ruGaMcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QcwM813m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A24AE606A32F
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 13:04:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QcwM813m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4099A1F00A17
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 13:04:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796475878;
	bh=3e8q1IC0rz/t0jxXk+LH0y+BT3bIYrUtNyzilpqC8lU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=QcwM813ma4Gekbtq4aZNModg3F45zoqfY28RRePUuZjblUb5+RaH9c/hWmNsknE52
	 1F1/V4gwmAlvZ70g3qiGbLOCD1+1Pdx4AKGuFYrTCJsFjIeDfDGuTz9m8J7r08cSJ9
	 w61XCfxGq3bBprWsHpJtEG5ZPsHrjxNdK/sj4Cfx/k5ch1IZ+acQaoQSvLVntA98zw
	 ZlYlereICUTN8SVm4Ae3pDV6co6H8khJWWQkNtmAd69XpX8TBNUva3DD58dzU+kzd+
	 rsaKdOrEs1GEyB1GjOPbWWn5rV50dfg/UhSPkZftnZLuzrByffKVBiB7puPfyZuAp9
	 VPaiOP+9Q2zcw==
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c530a7692bcso82626766b.2
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 05:04:38 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGsKpesct71/z1l1bVMNdfWT5bbOyMPuKBUpg/ka2I7oIV29rYyLkqbhcmIv+LIWxtF9RBIzqY8um+Ivc4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+VqGdnIqtEFfgu+8cU7T7q1pzXzqd27vSJwA1/+oGYaSczQ0f9
	JQ1uyGYsBSXQcRkkuSg46fBHszZe7cq3VR98T/H+U1OBmRrPbiwsmxNsaEVrbNYJbmRFJd8nivN
	c7agSu6x19sKuisSzqfqdepQAaeLAjBA=
X-Received: by 2002:a17:906:4fce:b0:c41:1e13:8891 with SMTP id
 a640c23a62f3a-c52621a24edmr332587166b.9.1796475876830; Sat, 05 Dec 2026
 05:04:36 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cifs-spnego-key-lengths.20261205@iiitd.ac.in> <20261205101555.227652-1-piyus@iiitd.ac.in>
In-Reply-To: <20261205101555.227652-1-piyus@iiitd.ac.in>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Sat, 5 Dec 2026 22:04:22 +0900
X-Gmail-Original-Message-ID: <CAKYAXd9eoNR94q7D1OM7HmZBFwXDVhQK6D-3sUbbPhBx4_+mzQ@mail.gmail.com>
X-Gm-Features: Aa3M54oDv3KvSa23FsrD7m4oSbuuy-JO_quleLvAzea1VVBGRWKC42Z-ZQoolBE
Message-ID: <CAKYAXd9eoNR94q7D1OM7HmZBFwXDVhQK6D-3sUbbPhBx4_+mzQ@mail.gmail.com>
Subject: Re: [PATCH] smb: client: check the cifs.spnego key lengths against
 its payload
To: Piyus Kedia <piyus@iiitd.ac.in>
Cc: Paulo Alcantara <pc@manguebit.org>, linux-cifs@vger.kernel.org, 
	Ronnie Sahlberg <ronniesahlberg@gmail.com>, Shyam Prasad N <sprasad@microsoft.com>, 
	Tom Talpey <tom@talpey.com>, Bharath SM <bharathsm@microsoft.com>, 
	samba-technical@lists.samba.org, linux-kernel@vger.kernel.org, 
	Kapil Vaswani <kapil@presceralabs.ai>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 7:16=E2=80=AFPM Piyus Kedia <piyus@iiitd.ac.in> wrot=
e:
>
> The payload of a cifs.spnego key is a struct cifs_spnego_msg followed by
> the session key and the security blob, whose lengths are in the header:
> sesskey_len and secblob_len.  cifs_spnego_key_instantiate() stores the
> payload as the request-key helper sent it, and nothing keeps its length,
> so the session setup code has nothing to check the two against.
> SMB2_auth_kerberos() copies sesskey_len bytes from msg->data into the
> session key and sends secblob_len bytes from msg->data + sesskey_len to
> the server as the security buffer; sess_auth_kerberos() does the same
> for SMB1.  A header that claims more than the payload holds makes both
> read past the end of it:
>
>   BUG: KASAN: slab-out-of-bounds in SMB2_auth_kerberos+0x3a8/0x5b0
>   Read of size 4096 at addr ffff888040f862b0 by task poc/9451
>    __asan_memcpy+0x24/0x60 mm/kasan/shadow.c:105
>    SMB2_auth_kerberos+0x3a8/0x5b0 fs/smb/client/smb2pdu.c:1809
>    SMB2_sess_setup+0x1b4/0x470 fs/smb/client/smb2pdu.c:2087
>    cifs_setup_session+0x49d/0xaf0 fs/smb/client/connect.c:4240
>    cifs_get_smb_ses+0xf4a/0x14e0 fs/smb/client/connect.c:2535
>    cifs_mount_get_session+0xc0/0x2e0 fs/smb/client/connect.c:3660
>   Allocated by task 9458:
>    kmemdup_noprof+0x2b/0x60 mm/util.c:138
>    cifs_spnego_key_instantiate+0x3a/0x80 fs/smb/client/cifs_spnego.c:28
>    key_instantiate_and_link+0x314/0x330 security/keys/key.c:544
>    keyctl_instantiate_key_common+0x240/0x350 security/keys/keyctl.c:1228
>   The buggy address is located 0 bytes to the right of
>    allocated 16-byte region [ffff888040f862a0, ffff888040f862b0)
>
> Check the lengths once, where the payload comes in, so that its readers
> can rely on them: the header has to be there and the session key and
> the blob have to fit in what follows it.  Only an overrun is refused; a
> payload with bytes to spare after the blob is accepted as before.
>
> Only the helper that the kernel runs for the key, holding the key's
> authorisation, can instantiate it, and the type's vet_description
> refuses cifs.spnego keys created from userspace, so this hardens the
> client against a buggy or compromised helper.
>
> We found this with a syzkaller-based fuzzing harness driven by an AI tool=
.
>
> Fixes: f1d662a7d5e5 ("[CIFS] Add upcall files for cifs to use spnego/kerb=
eros")
> Closes: https://lore.kernel.org/r/cifs-spnego-key-lengths.20261205@iiitd.=
ac.in/
> Cc: stable@vger.kernel.org
> Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
> Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
Looks good to me.
Reviewed-by: Namjae Jeon <linkinjeon@kernel.org>
Thanks.
