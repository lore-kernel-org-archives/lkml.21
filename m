Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796742019;
	b=TBALnnQm9y2gUwRSSkGmnq+5OBNJe61M0z4uxv5ZYuvwP8A6Ls8CdVBHquUiTnKMNXpH
	 dlxSAISJ3MkTqQFDxahn/AbuKceW47Hlvl5WCAx/SX9gGPrBO+VYYp2uNRSvT3pLpOZ+L
	 nAKWO2uA87ku3pA8zTzD1Elp3jF5sXI+sdsUuBNnhdo1gT6CnEkptWGNQBwTLrOf+H9iv
	 33raXbLX4OfFH54pa2ifGvl31f1PHcTh7PsnQZ73pKUivQXUJ2WPeZB0qJMwMVQwoQITN
	 Z+/qnlDU53KcKSHlJ6KThPfYdPg2ocLRj03R2UaiDQEupjoT7z2lR6mELWoukUjL98A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742019;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=YTTr7O5ND4V7Ms6u0rGNkqX5XlCQyf6TJb/ZziCPG30=;
	b=K42wNKqhLMqsiSbEzAgHuNmfrkdOvx9dIa0HpDi+czU3U/QGnpZMokgeaeeAd45fxaK4
	 PBnkfAgomBrtY1XlHgXKB4+YFOqfE8ZOPQH9Xot3rcbTYTAomWfx5F72e0EUNbxtUWP8O
	 sRiejwx1vx8UMCyen66B3rtR5jXK4vlq+yjRvNkvKOiEy4wOwbOD9sjuqwrQiFyTNJHZq
	 eXOu5W59RPpyyrsSygYAsHGgqDZr7sdvirKS07oRNqXOq3b6IwLxqyhlc+8EnlOVm304a
	 mAVmhQcMmQeS0Q7b9k5PTSsIOLVR2IsmfFpNDZ9SY0XzkWFNFjcDtuoIKVa094QPwCw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sciZ6fDo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.175
Received: from mail-vk1-f175.google.com (mail-vk1-f175.google.com [209.85.221.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB9FC606A336
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 15:00:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB9FC606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sciZ6fDo
Received: by mail-vk1-f175.google.com with SMTP id 71dfb90a1353d-5f0253fb411so1205747e0c.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 07:00:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796742018; cv=none;
        d=google.com; s=arc-20260327;
        b=Mv6Hx1tI0rE8ogTO+CRqBgbYN69E3S+zXgSyQwUCDJxbCgC2fl+WdAuwYNb1B5nJPE
         yuKRwJIhItXtmOvoDSH9GLPvW7zQDABsz96YDG9Zir8R3T9a9MG6h/C9YpGPN/jxW3rE
         D3gX37zBg2CftnVPO2h0I2tfciFMlSjloso9Mi98tJENNK5xJKnk0+63KGqm7zw34E9I
         onSSSe3zarUlPDUJRLRynukqQvpLubjdAxkiAPNJuO4P4az7F1jiCTQzeRSP1Ib7e5r8
         3ZP1UjjvA2ZAcSIWFbXBroyKXXw+C+a+0i6grfGZRhshYV0wrDwebUlkgGh6ID2LWBPs
         zKPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YTTr7O5ND4V7Ms6u0rGNkqX5XlCQyf6TJb/ZziCPG30=;
        fh=oGmLbwvXNO4Y5dtUOsNk2B/urMYOP60qyC4nI2td5hM=;
        b=C3+Gv0kiymJhNgaivF93hP9DgOW+9GBqRh/Dz2Zvtqsxk9CMDW+dxP6EZdVKdXO1Wa
         0yJLS/PEPj0sKwYKv1xNdsa4oaQ7/IRZmUEBTZ0gxwmxNN6X4rE0nQ9dxUrpUk2JWHjg
         AjdYbGNJePgFTyKOd0V+5ly+k9VXuQAxUT9OzYib2pHsjStFhBrM7/FQuokCMhurd0dj
         Lcr48TM07XEXT6R/9mglt6QXE2LLcLU8mwUXEbDFMgYVNL8EWWfUYufJcz8W/i1qTvnR
         sYekJXdOAzmnDH4ztDR5qsrDO1BSr0uUAPvNc46vitmVKR5PeTZVvEjGY48nPYK6T7eE
         EBfQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796742018; x=1797346818; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YTTr7O5ND4V7Ms6u0rGNkqX5XlCQyf6TJb/ZziCPG30=;
        b=sciZ6fDokBPosuVzbiJ8p6u2YaYTJgIgrUq6l56w3ZFfkrMBNkGriyy3zMG8Z6NqM/
         rXwndtEwya+6FMI+AkfiXS6pFJ3Ns2pqfnLEBYb5aXtmADnU+41ZhITsx1PmtSXgBRi/
         /tTXgiZCmnij5JB9qCwdAC9tRgq7BEJ9Aw5rMnCd500w5gI+A/PC1prUlkXX/4haT8x+
         xD39YC28j/O+TSk89OLIZ+12kv7ycf8xujB77rticmlObrDj923hJF138FPAGJsrRYFG
         +0lkxgHoBy1wMcrUikuhWAUH2cdzDVPz/9x2kEgIooKf7lC/eXP4pQSK+mIfh6UqjoWZ
         p1PA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796742018; x=1797346818;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YTTr7O5ND4V7Ms6u0rGNkqX5XlCQyf6TJb/ZziCPG30=;
        b=CqxjQQMgICcA3LEfixLq97yjowHfi0sCHVlRk2a1INcfVagv/7Sa0k4nwDGx6X5Q8t
         9ZopECCaIB5EAfmpZ4lk4oE9ObjBIxQInVSLbjrcQQEM0xMSt+7m+v7XnNmVPxeC1yPl
         2JNxRWrNBb4z0EoCRGp2PhvJS7pw7cc6+rQdXFoZSENI2GxoxYW/vxgkY6QlLEFTz/7U
         tHDjQlN4OIeAtW5dwdrRtuzSsi/N/nayr3L/cmW8JGUbObBLv5/A9c0thpmd0+6TteCE
         wMO2UkbWslq3Tu+oK6ylxknN92+RVwU0FjRqd1s3vg5Egt/3ooqS5RPjVb4MmA0EJGOT
         lt8g==
X-Forwarded-Encrypted: i=1; AL+hErFVs36eRA5JFyCLn1hVeWn5lLKa0j2nyvcGvPNzCDWCZq9g5vAMpbziG3RLMnt8VH4GidXo+MvUixZ4XTo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFub2bodQC0u68BkemM9as+sHzF1ji8y/ahMpd8PXYL+iXzE6eO
	l7Q1YsbNrms+9UZNjd5G7O///GvtRihwsvfDIfRmsbRRZ2jIQqCSWbgKMZ1Z/eVN46oYkdpVHrs
	OAee83QKr5gBiSCM68B2Vzvx8DqsamSw=
X-Gm-Gg: AZFdTZexUnrGHifWPd80Zj+wodBU+c6bQA7OmURVwMYXwUWsmSXafxq406t27uLqWOi
	JdsT4JoG0ofqbhHizPyqxJEC1MMyQxl9NqE0HVZg3dK8dwiqoL5gIqmus23F7b959g7T3Mernf+
	vNPBvUcdE1jjSEqc5kcAcEzfPxwPwOv2Y+pnB0sGA1/c6tjYuxsxoozEe3Lfan3Aohf36SWXDjv
	lBI+MYxY7MVM//udaW3r4J+jp4dtluvnprcaK5kBVbbaqXEizef7p8yORh47VTcJ6maV6IZ/IpX
	7ZY6kez+IqkyFDUMKPf08lBikLDpsrMhjWlBqzPjOokcxJx90L4XpsQ3YYird/9JANce0gQOyH1
	SIFrm3dwYGhFUzZJotwf0y5DTEvq/NzWRRBELai7FXRWaE7UQw1GsOA+NhKiO0eR1DQTQXAyRfr
	P5w1ER1JyYKhTECMlVTm784UvwaSCFC4Jf0rRKq4ms6K9OKAQrxr1AxerzO+4huUj0KkVXByL72
	9hmn/vTZy3PPSXm4Z/XttuKM6UpMvJ880s2SPfQBWbjOdgxBKDmtKiy9OCICjm1haBEVyWz
X-Received: by 2002:a05:6122:401c:b0:5ea:dbae:3cb1 with SMTP id
 71dfb90a1353d-5f01d0e8d51mr12652738e0c.19.1796742017578; Tue, 08 Dec 2026
 07:00:17 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796599025.git.edumucelli@gmail.com> <cover.1796639569.git.edumucelli@gmail.com>
 <9ad7345e3a5a51a572dbb35b0c8c2d452e34b71c.1796639569.git.edumucelli@gmail.com>
 <undine-1796741852166545366-9bc54e53dd81dc95@undined.local>
In-Reply-To: <undine-1796741852166545366-9bc54e53dd81dc95@undined.local>
From: Eduardo Mucelli <edumucelli@gmail.com>
Date: Tue, 8 Dec 2026 15:59:41 +0100
X-Gm-Features: Aa3M54oJ1MoIv8_WyJKopDCd9l9Tb3MChOTGmc-3v4O_G1GDv1RjHgOF548gv9Y
Message-ID: <CAK0NWSOgQoL1y9kM1fkedZCieFBS6MbjJPX2ZV2tMn9hntKRwQ@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] tools/bootconfig: Report stdout write failures
To: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Cc: rostedt@goodmis.org, linux-trace-kernel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Masami,

Makes sense, thanks for the clarification and feedback.

Best,

On Tue, Dec 8, 2026 at 3:57=E2=80=AFPM Masami Hiramatsu (Google)
<mhiramat@kernel.org> wrote:
>
> On Mon,  7 Dec 2026 11:32:48 +0100, Eduardo Mucelli Rezende Oliveira <edu=
mucelli@gmail.com> wrote:
> > The display modes can return success even when their standard output
> > cannot be written. A small valid configuration sent to /dev/full shows
> > the same false success with compact output, -l and -C. Scripts can then
> > treat incomplete output as a usable result.
> >
> > Flush stdout before returning success from the display path and account
> > for errors reported by the stream earlier. Leave successful output
> > unchanged. Add regressions for all three display modes.
>
> I think this is too corner case. If this happen, your system is already
> full and may cause another issue. To simplify the code, Nak this.
>
> Thanks,
>
> >
> > Fixes: 950313ebf79c ("tools: bootconfig: Add bootconfig command")
> > Signed-off-by: Eduardo Mucelli Rezende Oliveira <edumucelli@gmail.com>
> > ---
> >  tools/bootconfig/main.c             | 10 ++++++++--
> >  tools/bootconfig/test-bootconfig.sh | 13 +++++++++++++
> >  2 files changed, 21 insertions(+), 2 deletions(-)
> >
> > diff --git a/tools/bootconfig/main.c b/tools/bootconfig/main.c
> > index c85e58fcb6b0b7..1a0ac55ba3eaca 100644
> > --- a/tools/bootconfig/main.c
> > +++ b/tools/bootconfig/main.c
> > @@ -560,7 +560,7 @@ int main(int argc, char **argv)
> >       char *apply =3D NULL;
> >       bool render_cmdline =3D false;
> >       bool delete =3D false, list =3D false;
> > -     int opt;
> > +     int opt, ret;
> >
> >       while ((opt =3D getopt(argc, argv, "hda:lC")) !=3D -1) {
> >               switch (opt) {
> > @@ -599,5 +599,11 @@ int main(int argc, char **argv)
> >       else if (delete)
> >               return delete_xbc(path);
> >
> > -     return show_xbc(path, list, render_cmdline);
> > +     ret =3D show_xbc(path, list, render_cmdline);
> > +     if (!ret && (fflush(stdout) =3D=3D EOF || ferror(stdout))) {
> > +             pr_err("Failed to write bootconfig output.\n");
> > +             return -EIO;
> > +     }
> > +
> > +     return ret;
> >  }
> > diff --git a/tools/bootconfig/test-bootconfig.sh b/tools/bootconfig/tes=
t-bootconfig.sh
> > index a93a40d11d278f..05d88b20a251fc 100755
> > --- a/tools/bootconfig/test-bootconfig.sh
> > +++ b/tools/bootconfig/test-bootconfig.sh
> > @@ -280,6 +280,19 @@ for i in samples/good-* ; do
> >  done
> >
> >
> > +bootconfig_to_full() {
> > +  "$BOOTCONF" "$@" > /dev/full
> > +}
> > +
> > +if [ -c /dev/full ]; then
> > +  echo "Report errors writing bootconfig output"
> > +  printf "%s\n" "kernel.bootconfig_output_test =3D on" > "$TEMPCONF"
> > +  xfail bootconfig_to_full "$TEMPCONF"
> > +  xfail bootconfig_to_full -l "$TEMPCONF"
> > +  xfail bootconfig_to_full -C "$TEMPCONF"
> > +fi
> > +
> > +
> >  echo
> >  echo "=3D=3D=3D Summary =3D=3D=3D"
> >  echo "# of Passed: $(expr $NO - $NG - 1)"
> >
>
> --
> Masami Hiramatsu (Google) <mhiramat@kernel.org>



--=20
Eduardo Mucelli R. Oliveira -- http://eduar.do
