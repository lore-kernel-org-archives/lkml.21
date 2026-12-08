Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796742495;
	b=gqAXKnDHTMta3XmPU0KUlCVrcEX5Qh9lpzT7D4UsD/2jGzjp6/u8tKSpNCwKV50h7oLB
	 fPBlggsnRBvtDpncZyGgenxZR95vWHjIntxirMrIZDhqZfYn/O1ZdgwRoK1XvJILQ5ICv
	 cr2pY20ljKKNYjqFnpZF8XiCHThPLYVFrcSU2b0PGeKmzWxbXLE7S91GBKcJrlNWl8xOr
	 9poBVQDpIS5KHsJOvAPkszNBDLR1yiclLXVanQ1QxXsmKDrk5MLJspO6qBM2ZBrrJ3fm6
	 fiVIMKgAPjcen51Ggmo6FnGYhbKCZZq2ZdAbEpLvQcKJp7OUxTGbnGxKY6EpbdmPamw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742495;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=6RSNA28cnu96i9Xn+oZzp8R4Clo9XjO4+8tZik66NPE=;
	b=cTmK6m1r7UR+4tAu1VY7SlR1lmFLhfTFYDCrQnj/qdavV4G4tAGgW4aXZaneXE3p8rEX
	 G94hxvEUa7S4qXqSIMg6yZgNMQUcvHc8mcqS5+DKo0yi+Aa0KZGkPAszu9ZYH4jNRpJTK
	 aF+Mjs4F+xYS+9s8eVsnLSSlBIrQXt8T5eKzkTDCfHVltZdQytuKJnhAy/Q42iUxzm9/Y
	 BQfEGzrfEmZQv10X0aDC8e3SSY5WfJ7eYXXRjh9vG5ZoKw+G1RopqFDZ5jbx5HOhtIvgb
	 LZchTHjTIlOnug1S5t7PQfHqoUoWmvRJoO3LMD7LDRn/e3PTP4EKBcGzzf6+c0N2jlQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mf4H7yCF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.42
Received: from mail-ua1-f42.google.com (mail-ua1-f42.google.com [209.85.222.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C6AB606A330
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 15:08:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C6AB606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mf4H7yCF
Received: by mail-ua1-f42.google.com with SMTP id a1e0cc1a2514c-99e1b352df9so1125738241.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 07:08:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796742494; cv=none;
        d=google.com; s=arc-20260327;
        b=FMa0PkzWxtO52BCJTzrtz5AYP0R+YgRZQa5JeLfFEQPe+mg1dLoGi7Rq61Bv6YX+5P
         ULRUuECyjGpqcC2BwXvtrPiInuJTV4vEK9Z+3m2n4kDZXjjP0Bj5vY111zxSefELwWwd
         QJfT2dvi5VAU2LIshsVSFWwM9DnawC505OhBmaoklzIq+Tz7PkExo7FySEjtj7S0TiDI
         SEI7NmXYe3VlMcimu2n+QVii7tkHfh0nBtjomRPhYluhughHhCHgurq7gTZR+SqAj3K4
         SG+YZ8mVnVSkrApcJ9F77ebLd5u6uw8pLpAIs+3CCpAt13W8z0WBNZg4XcFS+dJldX4p
         g2Sw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=6RSNA28cnu96i9Xn+oZzp8R4Clo9XjO4+8tZik66NPE=;
        fh=Tuc75EEFVRfh1gewAhJbU7uG2j2CrMjF+OXzqAzh0FY=;
        b=iS9aTeTCCU7JocNVJk2EBTzcmPt3dinCmJ1zNYB876jKkH60qZ6KNB+sEP0aNtYuWQ
         drJsjdLmXIAfdxXQF9pWKX1KvgzHXSVsEOiX1WRs7jjHkgGCx+Yt4YJhXWUXFFqSwT5K
         qY3cXIqIe50wTgPdH9NQg5bGaIVWyItmJUYyLlu6TD7cbnQCJaaCMdzpB46R4GEvlZqr
         oynFLrgDfwNUYz3Dhqe96HfqaGet0y7/l9dfm8YqWxJB4cQqeLKYny3zYBfrpQRjmW6v
         3gDFgkYw1MZ3NjeUgxrL8jgd5ZN5NZA1PhemzPRL3RzxLpKUJy31NOl0ybRfZmd2JF/Q
         FCGQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796742494; x=1797347294; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6RSNA28cnu96i9Xn+oZzp8R4Clo9XjO4+8tZik66NPE=;
        b=Mf4H7yCF5Iv94UxP1oe85qU++uf5WHqNJP63J36ryAzbCGN5p0m7hJBVyA69UczPo7
         B3xlmZLpGMeuR6Jw7tE3BAaE8eQ4Eh2BTyA3+4vw+LGmsHgt2jqQJbD6bVpnKBvy6Qrb
         l3xreT311vT9btpOWTWCuna5MGf9IqvjwTFDnv2OrjRChtHhiDWLv4S6wxB2ODa5ATUn
         MifAVThmeBu4JdArNb0B3tNq7xAhSTg1/BGWsXqHRSXT5sVQBOqiZAHTeqxb6Z+eSiI8
         3Ou384gzED8YdMXq2r7xQSLggCvIIeDobXy716DsP01EZgfZyRZ+DSInBEtJ96RWnMbk
         MWUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796742494; x=1797347294;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6RSNA28cnu96i9Xn+oZzp8R4Clo9XjO4+8tZik66NPE=;
        b=lRelAyJIVqOVLCRs6FUJd+AOu/whtk2IvVkG1XXsFAvOTXynafh8zhL6xrxuDoC1TI
         UMYdCKVgOoVXBFQkofxRfsYRMIv46Oo5i/W0y3um8NO3cwI1I6/Qdo8ouMmzMvIHgWqr
         Cym47Hdxgt5R/+kyEQQByG4qzHSYZmcfynNkPQ+TGTd9xzs2Vw+9HtbwiZLYTE3SQaRZ
         yMi5JSS/zmKMzf8GTy1nWXE30RNa8FQpM55Z/2+R5kBolFMRoAX5oGI4s9kuzq3K2U9T
         ADSxs+TdybeA7+oGFhMS8AurmSDVkBZOaTkQm9KgYbd7bc+x75YhOpl+IAoOVEBtSToV
         4ZXA==
X-Forwarded-Encrypted: i=1; AL+hErHz3apgZea6MhKhVEnbQHeRFDZr+wPEmhyCa/di006mR0/pz972PIwQsEEVi+wtgN+7TCAo7FI1s2dEITM=@vger.kernel.org
X-Gm-Message-State: AB4q+uG4wh0327bYSp/SzqYfzA61uPRdguXRBXntc+A1h6rBW1rM98OT
	3hIRQjF+92zHeNjd9IIQr24asJDpu6ikKcxUyrx3LHbBSTINyvtSj+EhQqlKXa/HXSsD37qeXgH
	CmXsALC34J+YgOzGK1lACEXxo3KSexKE=
X-Gm-Gg: AZFdTZe/MV7R+nzm9hcxvvBu/clLteOZ75pAamS/+8+Q3yYMMP9Ss816VbqwEx+DrJG
	n6hxdvINArBXZZJB6evY2/pHkRPtxpqfp7XMyTKkWxQG5enjrkLaC7DwpQv0t+X0ArWKgnnABof
	xOjP6hiIR6LVcMnrvKU4gwvbNO4WGEjwRt+nnVvhndpxI0gLBVc5C7vI0IwzQZfVhsyAJ/c7iT6
	CqHiLZ3KqsDmBM/PQYIGfHyMliJ5qY9lB4WCfBxtv6HRUnjngYmr3JP8Na67dNm/2JiHUzenA0y
	fFiSqHip+10aKnAPMLwi7YN4I4wgQ9DnYklRO0kEo9+hilBYjqUIqhWj+4p8fWDBPu1oWyQzkWB
	p3/FQZLmrAai2Vn65y7xRl9pD5N79lbkRLo093WEtPFBgP8cMuurqN7+34luYMtvHNObx9P18fO
	HrpeS+OuDETAo7dKw8EBEvvRw+YaQeR2lsTBLkSQBwp97vdIeeJsBzUaWLu03DZg7ZUcvUJwx21
	qPfjioCNEZF2fA23ScygHdXhN+bW6f2vT6ZvzYo0ye2gy+pqCifxHxBtXLsjqUlsB8NTch3
X-Received: by 2002:a05:6122:3402:b0:5eb:2a6e:d3a7 with SMTP id
 71dfb90a1353d-5f01cfade3cmr12382070e0c.12.1796742494028; Tue, 08 Dec 2026
 07:08:14 -0800 (PST)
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
 <075c4754f9116b96487b72f48d7df3929151550f.1796639569.git.edumucelli@gmail.com>
 <undine-1796741964365578949-89ac709a399787cc@undined.local>
In-Reply-To: <undine-1796741964365578949-89ac709a399787cc@undined.local>
From: Eduardo Mucelli <edumucelli@gmail.com>
Date: Tue, 8 Dec 2026 16:07:36 +0100
X-Gm-Features: Aa3M54rsfTkWwvkmfZhvCzUR3O2JX28JVbgdsFseebZ72tlf7kDss4NPsUIVE-U
Message-ID: <CAK0NWSOnw-gtp4+YtWpfbokzdqpx+1em4cjBJ2ceEf643gX4ug@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] tools/bootconfig: Return success for -h
To: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Cc: rostedt@goodmis.org, linux-trace-kernel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Masami,

No problems, appreciate your review.

Thanks,

On Tue, Dec 8, 2026 at 3:59=E2=80=AFPM Masami Hiramatsu (Google)
<mhiramat@kernel.org> wrote:
>
> On Mon,  7 Dec 2026 11:32:49 +0100, Eduardo Mucelli Rezende Oliveira <edu=
mucelli@gmail.com> wrote:
> > An explicit request for help prints the usage text and exits with the
> > same failure status as an invalid command. Shell scripts that check
> > whether bootconfig supports -h therefore report a failure after it
> > prints help successfully.
> >
> > Advertise -h in the usage text and return success when the output is
> > written. Share the stdout check with the display modes so -h also
> > returns failure if stdout rejects the help text. Keep the existing
> > failure status for invocation errors.
> >
> > Test a successful help request, a missing operand and a help request
> > redirected to /dev/full.
> >
>
> Also, NAK. I think this is over-engineering.
>
> Thanks,
>
> > Fixes: 950313ebf79c ("tools: bootconfig: Add bootconfig command")
> > Signed-off-by: Eduardo Mucelli Rezende Oliveira <edumucelli@gmail.com>
> > ---
> >  tools/bootconfig/main.c             | 21 ++++++++++++++++-----
> >  tools/bootconfig/test-bootconfig.sh |  5 +++++
> >  2 files changed, 21 insertions(+), 5 deletions(-)
> >
> > diff --git a/tools/bootconfig/main.c b/tools/bootconfig/main.c
> > index 1a0ac55ba3eaca..4f736934805ce3 100644
> > --- a/tools/bootconfig/main.c
> > +++ b/tools/bootconfig/main.c
> > @@ -538,12 +538,23 @@ out_rollback:
> >       goto out;
> >  }
> >
> > +static int flush_stdout(void)
> > +{
> > +     if (fflush(stdout) =3D=3D EOF || ferror(stdout)) {
> > +             pr_err("Failed to write bootconfig output.\n");
> > +             return -EIO;
> > +     }
> > +
> > +     return 0;
> > +}
> > +
> >  static int usage(void)
> >  {
> >       printf("Usage: bootconfig [OPTIONS] <INITRD>\n"
> >               "Or     bootconfig <CONFIG>\n"
> >               " Apply, delete or show boot config to initrd.\n"
> >               " Options:\n"
> > +             "\t\t-h : Show this help\n"
> >               "               -a <config>: Apply boot config to initrd\=
n"
> >               "               -d : Delete boot config file from initrd\=
n"
> >               "               -l : list boot config in initrd or file\n=
"
> > @@ -577,6 +588,8 @@ int main(int argc, char **argv)
> >                       render_cmdline =3D true;
> >                       break;
> >               case 'h':
> > +                     usage();
> > +                     return flush_stdout();
> >               default:
> >                       return usage();
> >               }
> > @@ -600,10 +613,8 @@ int main(int argc, char **argv)
> >               return delete_xbc(path);
> >
> >       ret =3D show_xbc(path, list, render_cmdline);
> > -     if (!ret && (fflush(stdout) =3D=3D EOF || ferror(stdout))) {
> > -             pr_err("Failed to write bootconfig output.\n");
> > -             return -EIO;
> > -     }
> > +     if (ret)
> > +             return ret;
> >
> > -     return ret;
> > +     return flush_stdout();
> >  }
> > diff --git a/tools/bootconfig/test-bootconfig.sh b/tools/bootconfig/tes=
t-bootconfig.sh
> > index 05d88b20a251fc..262a379742219d 100755
> > --- a/tools/bootconfig/test-bootconfig.sh
> > +++ b/tools/bootconfig/test-bootconfig.sh
> > @@ -41,6 +41,10 @@ xfail() { # fail test command
> >    NO=3D$((NO + 1))
> >  }
> >
> > +echo "Help command test"
> > +xpass $BOOTCONF -h
> > +xfail $BOOTCONF
> > +
> >  echo "Basic command test"
> >  xpass $BOOTCONF $INITRD
> >
> > @@ -290,6 +294,7 @@ if [ -c /dev/full ]; then
> >    xfail bootconfig_to_full "$TEMPCONF"
> >    xfail bootconfig_to_full -l "$TEMPCONF"
> >    xfail bootconfig_to_full -C "$TEMPCONF"
> > +  xfail bootconfig_to_full -h
> >  fi
> >
> >
> >
>
> --
> Masami Hiramatsu (Google) <mhiramat@kernel.org>



--=20
Eduardo Mucelli R. Oliveira -- http://eduar.do
