Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797234610;
	b=xkSShonAXTO0hMphTEhrettdO1ZV8fjs4JY8DBEkUj/8GjMYXosntDZhZmGZjtITjbPt
	 YrRFV/GnQoJh11bz+ZD2v9pt3urf83gVtUqTSwcHWfYTXvugMCAacuQel+Tv41puvpHTi
	 nc90gmfMEuYEyQBl4Hu2WoBBlWAnilwtlNBj9ytr0WZ5qNdK4Z6yTcDaISZ01N13x71BA
	 7A5BAPprVvxRjfPTvAa6v+mGqidq3SxPplqGtvWYJ72NLbw6cdNsrFZDSPHDEYgYHj1QS
	 euDWlVnzZHP8iQsv2zfjdd+b/y7I8zFg8nXWC/UIxC+Bsu7t3wg65gnNnsEQ/+dc6QA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234610;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+qpgTKUHHdh+0PxcE6s1d36wl96lyefCNCRQHvQCVcM=;
	b=XFAl3WwpyfRDpBtq/9SHvg/A8KrVBVg8ZuOU0+C9FVrXvZuGpCnKWvjJrPBlcL3eUlT8
	 b+3vKKRYbudsM6FefhEEDjWmfjTeouAHje5/Ue2tEDsEwujqNXUk55wXTK3t53rlU0iDf
	 fTdCLDKrB7tufyIBMIRX0ZJHkBjV9nlDLCsyj+OjWFSeRegT2dKhaN9AeW2+K3fxD72zp
	 Udqy1kgQFDf72BbvnCkSa109hYNEf59zNx4pz8MvzumUK4bxgQXYIN520WOoKn/LICZ6w
	 zoKPX9DscfVBN5rM2Juf5usHXNjDFD2uuRgBQhuzJ3UaAoe21wpaCI3SOmbz8UlScxw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Az4ZCj6u;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E902F606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:50:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E902F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Az4ZCj6u
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6b587538a37so3344751a12.2
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 23:50:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797234608; cv=none;
        d=google.com; s=arc-20260327;
        b=YMG0GO6uRLJlKwtPL/PMHm+Fh01zYABG2ESulxTKzpj5hFt9Uv7A6jp3HYj2zlpsXN
         2cMZEzeCXECAJXeZ/f6cpsL/BfeiXnFzQvrmkbIO9QZ9OXyBSUmXXOu6BMbQ9Dq4m3Av
         txNBkpFAcL0LQjYawLFNJu/Ijl9a3iGUCMWiHNeXhSOWA4GQ7PziRVZGvAg7X9xsj+pb
         SFNpHuXLvT4Rgm1OK5/NL4olvVafJA4saz62IU3iD6lYEQPHg0kcAgZ7qrMKlBnRdwJa
         X8sYaRWMZScLZZ+cFn2GH9/dU3lG0lQ/ZRL11NlDvjoEwMvRSDJaym6r/Gaxc9U36vgM
         /8WQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+qpgTKUHHdh+0PxcE6s1d36wl96lyefCNCRQHvQCVcM=;
        fh=FIYEkFJlNA6W5BUuyUZ5sP5U7QWs8yPdd6T8zMfnDrY=;
        b=X075Z28FlLn6b+rOVyX2urkTlcDHA1yx+p2YIsABqarPBZHK6mEz5sl7fJQFsn+NOa
         mFcicfiJI0nLSqRlvqcHKZa88M9Gy1CKcFBdNsbvfvavaK2aLw1qkmNBgkyiP2I58kOm
         iNic7owE0EP5Bj10nKQf7OkLhuMFI4aWKpV8f1nxh6ZABdV7MbCPx8pcj0cjX07gwGcA
         XxLV11llh1whenYSJv42xQwOnayC87Fv9beTfXiLhTNCBDI2gK8FI2JB77/ufsA1Lyek
         nOmu09IOiWYiwrHe7iYZTK0NgPBwE8Kh/4556l+85eRcebsXrZKq/fHm7TcJ7d4kgia6
         CtUQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797234608; x=1797839408; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+qpgTKUHHdh+0PxcE6s1d36wl96lyefCNCRQHvQCVcM=;
        b=Az4ZCj6uD00DXY0q1BZ95Bo/idYpA1FsZCCrf1jHy15US4i7c0YG8bLNv5D4IkcGkS
         WJ4rPYflyduDidCzaJjG3ClYrB3nWmWkaq5Qmh7wZy2wpiiBokMYZXP3Xweo57eXcgD2
         /v+tac2tlc8PxstvbMl9yJE/QzAx8x7StqPxAlwha74JQKpol2EM01Kq5xChBMoAp6Tf
         /or5S4VjABoHmWGPfT4mfeS0AP4Veoh/1YyLUbuzgbwpx+BTgQdvxw/D4IGRmdXH56wD
         WdkUI8VYDZxI1olpmLl9ZkAZ+Lu+9h2hh8DtVKM7D1rkanZBJTKoAKtVRglOQsTBvhLo
         wv0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797234608; x=1797839408;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+qpgTKUHHdh+0PxcE6s1d36wl96lyefCNCRQHvQCVcM=;
        b=CAwvPqV74RaLxLiqUWMry//+UqBOSokmcRNQ0Xs9fwPnZFDiX5DICCsrfUrb7dh/6j
         Ahbc+PP1Q5EPxu/a/wHCR4I7H4LkK1gH1ekNeKaOqA2PWMbOxemFzu1x+GmHdPcn5kJ7
         DI3Thj5kywimtUKkb8aiBSV4v7pk9eQ6YQjkmPN3DrmWSpBXd6Nl2Xsf/r6cePS46xw6
         e10sZSo6nSShWQsuVT7kX28k8BSoKTRJhnysYHLIS7weL17aHlskJcDINm8rkpz4WSzb
         7MoX2/r3iHWbv4tlgpGaXHi7jjI6wPGUT0lN7iyxeTTRs0LY6ApTnegYk1wB8UuGTs0s
         cXgw==
X-Forwarded-Encrypted: i=1; AL+hErFOZz3s9A0uLL+02ZPGVkhshjiO6YAvlllLtsDLSV/1Xi+Xvxu2Rq9xx7tb+9or4yyXYUD3E+4+4awGFzw=@vger.kernel.org
X-Gm-Message-State: AB4q+uH06WfMeESTBRakjW/N3vqJyl2MADFJbuzIsqzR1Z6pmKlm9JVX
	Grko5Go7HaDKQjOdIhtvhtjY2pbxXgcRLHrZLznQt9XY6m/fZB1Z9zq0c+GVYmylhiZ1X0Q0GFL
	+Kxr+7Dn+cvjDZjfgYwOZWROMq//uwSQeXcbSPcVEPXJAoh4AIT2QCqSDew==
X-Gm-Gg: AZFdTZcTt7Kw3+pMKYn88WDrvaapNHCQAdhhRMcdaWCA1aanW5xXaQ8ojxNp6tT0ASv
	6QZvoD2YGgUofKDWB1+nV1fcPm9xu5ROKMhhcvR4MgJfpmOGXV1osJ2tmdlBkjjRGvljeSXWRNE
	folTG4uZ5tsRgt2gZrr0j1w21tYuFlISCaXBdJ8Kmx1k9umnXprKu5lSXsfHSACR2ZX/PAo27P3
	iSWwN/FOzGIlcxcd69qmnkW3DdwiHw56vWOzEP5x9MCijir140Bxw6IztmByrypXzfLYkMQj9ph
	N3g7Cl/Y5oGAikE5Dfl6Vs3/uyAlUyhzKwpjThuG5IzfngSZz4a3aFWB7DoXsMC5fv+tVy/ypbb
	kNyY96Xev6lb/COj/OW2oZ8eBZ4y+Qc/YIDD7A1s=
X-Received: by 2002:a05:6402:3644:b0:6ba:1f74:ba6b with SMTP id
 4fb4d7f45d1cf-6c36d01fd31mr2730127a12.36.1797234608087; Sun, 13 Dec 2026
 23:50:08 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <b06e1fc2-87f1-4004-8102-c8cc8928345c@intel.com>
 <awOwIrJLVLJJVWNq@chenyu-dev> <c8f156fd-bf29-463b-9b42-fa572ce87c5f@intel.com>
 <awZtxwVxIRx/oyOB@chenyu-dev> <89f56594-9088-4b3e-ac7f-0cf911e08731@intel.com>
 <aw66r2eyLGOTHXXF@chenyu-dev> <b093f7b6-384a-4d16-9b98-caeb4161d825@intel.com>
In-Reply-To: <b093f7b6-384a-4d16-9b98-caeb4161d825@intel.com>
From: yunhui cui <cuiyunhui@bytedance.com>
Date: Mon, 14 Dec 2026 15:49:54 +0800
X-Gm-Features: Aa3M54onLTCgw8UojrhofpLjORDjWVDqFBC3peYTnKUvwub7tSdaxDfdOSlus2I
Message-ID: <CAEEQ3wmAWvd4Tk8SneS8UGoCpSdWrnyD0Nud5gfnyCGC4P03eA@mail.gmail.com>
Subject: Re: [External] Re: [RFC v3] arm,x86,fs/resctrl: Generic schema
 description Proof of Concept
To: Reinette Chatre <reinette.chatre@intel.com>
Cc: Chen Yu <yu.c.chen@intel.com>, Tony Luck <tony.luck@intel.com>, 
	Ben Horgan <ben.horgan@arm.com>, James Morse <james.morse@arm.com>, 
	Dave Martin <Dave.Martin@arm.com>, Babu Moger <babu.moger@amd.com>, 
	Drew Fustini <fustini@kernel.org>, Fenghua Yu <fenghuay@nvidia.com>, 
	Jinjie Ruan <ruanjinjie@huawei.com>, Borislav Petkov <bp@alien8.de>, 
	Thomas Gleixner <tglx@linutronix.de>, Dave Hansen <dave.hansen@linux.intel.com>, 
	Peter Newman <peternewman@google.com>, 
	"chen.yu@linux.dev x86@kernel.org" <x86@kernel.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Reinette,

On Tue, Dec 8, 2026 at 11:43=E2=80=AFAM Reinette Chatre
<reinette.chatre@intel.com> wrote:
>
> Hi Chenyu,
>
> On 12/1/26 4:16 AM, Chen Yu wrote:
> > Hi Reinette,
> >
> > On Wed, Nov 25, 2026 at 03:15:04PM -0800, Reinette Chatre wrote:
> >> Hi Chenyu,
> >>
> >>> OK, I'm also thinking of the min/max/opt clamp among different contro=
ls. As you mentioned in the cover
> >>> letter, this logic can be embedded in fs/resctrl(by doing santity che=
ck in the staging buffer)
> >>
> >> In the cover letter I was actually trying to convey that doing this re=
liably and consistently in
> >> resctrl filesystem is difficult and leaning towards this being done by=
 architecture. resctrl
> >> filesystem should be able to handle relationships among controls if th=
ey support the same
> >> control values, but that is not guaranteed.
> >>
> >> Consider, for example, the example of MPAM's min and max controls (I t=
hink region-aware may
> >> have similar layout in legacy mode?):
> >>
> >> info/
> >> =E2=94=94=E2=94=80=E2=94=80 MB/
> >>     =E2=94=94=E2=94=80=E2=94=80 schemata/
> >>         =E2=94=9C=E2=94=80=E2=94=80 MB/
> >>         =E2=94=82   =E2=94=94=E2=94=80=E2=94=80 MB_MAX/
> >>         =E2=94=94=E2=94=80=E2=94=80 MB_MIN/
> >>
> >> When in legacy mode user space can set new control values for the MB a=
nd MB_MIN controls - since
> >> the MPAM driver manages the conversion from MB control value to MB_MAX=
 control value it is not
> >> obvious how resctrl filesystem can enforce the relationship.
> >>
> >> For now I've just left it as-is - the filesystem allows user space to =
write a control value to
> >> the MIN control that is larger than the control value written to MAX.
> >>
> >> As noted this is still an open so we can discuss now as part of this R=
FC how best to handle this.
> >>
> >
> > Thanks very much for providing the direction.
> >
> > [Open1]:
> >
> > If I understand correctly, control_mode determines what the schemata fi=
le
> > displays. I thought that in "legacy" mode, schemata would show only the=
 legacy
> > controls. In the MPAM case, shouldn't "MB" be the only control displaye=
d in
> > legacy mode? Why is "MB_L3_MIN" at the same level as the MB control? Di=
d I miss
> > a discussion about this? I expected to see only:
>
> resctrl always intended to make new controls available for use via schema=
ta file as
> soon as they are supported. Even so, a new control may have an equivalent
> control that is already supported by resctrl and in this scenario "contro=
l_mode" solves
> the problem of which control is exposed via "schemata" file.
>
> MB_L3_MIN does not have an equivalent control already supported by resctr=
l
> and can thus always be presented via schemata file.
>
> The history behind this can be found starting in message
>
>         https://lore.kernel.org/lkml/aNFliMZTTUiXyZzd@e133380.arm.com/
>
> where the term "shadow" is used. For example, quoting that message:
>
>         "multiple different schemata entries that shadow each other (i.e.=
, control
>         the same hardware resource)."
>
> The original proposal was to use a "#" schema prefix _just_ for the contr=
ols
> that are used to back other controls. You can follow the discussion
> starting with above message.
>
> >
> > # cat /sys/fs/resctrl/info/MB/control_mode
> > [legacy] native
> > # cat /sys/fs/resctrl/schemata
> > MB:0=3D100;1=3D100
>
> "legacy" and "native" are the names that came out of the discussions but
> if you have better suggestions then they are very welcome.

control_mode can currently be switched at any time, including after the
resource is already in use: the default group holds tasks and CPUs, its
schemata may already be configured, and non-default groups may exist.
Since control values may be reset on a mode switch, switching on a live
system can change the effective controls, not just the interface the user
sees.

Is a switch on an already-configured resource intended to be allowed, and
if so, what should happen to its existing control values?


Thanks,
Yunhui

>
> >
> > rather than:
> >
> > # cat /sys/fs/resctrl/info/MB/control_mode
> > [legacy] native
> > # cat /sys/fs/resctrl/schemata
> > MB:0=3D100;1=3D100
> > MB_L3_MIN:0=3D0;1=3D0
> >
> > MB_L3_MIN is at the same level as the MB control because
> > in the code it is added in the same level as MB control:
> >
> > list_add_tail(&mb->r_ctrl.entry, &r->controls);
> > list_add_tail(&mb_max->r_ctrl.entry, &mb->r_ctrl.emulated_by);
> > list_add_tail(&mb_min->r_ctrl.entry, &r->controls);
> >
> > As a result, in legacy mode the control iteration helper
> > resctrl_enabled_ctrl_iter_next() iterates over both MB and MB_L3_MIN. T=
hat is
> > why schemata displays both of them. I wonder for this case,
>
> Right. MB_L3_MIN appears in both "legacy" and "native" modes since
> resctrl does not currently have an equivalent.
>
> > can we add a dummy legacy MIN control, and link the MB_L3_MIN
> > under the legacy MIN control, so we can only display the controls
> > in the first level?
>
> resctrl does not currently have a "min" control. Adding a dummy
> control that needs to be emulated from the beginning seems unnecessary
> complexity to me. Could you please elaborate why it is required?
>
> >
> > [Open2]:
> >
> > Besides, if I understand correctly, the comparison between multiple con=
trols
> > comes down to this check:
> > verify that user_min <=3D hw_max && user_max >=3D hw_min.
> >
> > Intel region-aware MBA requires this sanity check, but MPAM might not. =
As Ben
> > mentioned: "The MPAM hardware configuration is still well-defined if
> > MIN is greater than MAX". So we can implement this check in the arch dr=
iver.
> >
> > Can we say that min/max comparisons only happen between native controls=
? Since
> > the legacy control does not currently support min or max, would every n=
ew
> > control be a native control?
>
> Whether a comparison is between native controls is independent from wheth=
er
> it is the architecture doing the comparison as you demonstrate below.
>
> >
> > If that assumption holds, the validation could introduce
> > resctrl_arch_valid_range_bw(r, ctrl, bw) and call it from bw_validate()=
.
> > If the values are invalid, then it will be discarded from the staged_bu=
ffer
> > and not reach the hardware update. I'm thinking of something like below=
:
> >
> > bool resctrl_arch_valid_range_bw(struct rdt_resource *r, struct resctrl=
_ctrl *ctrl,
> >                                u32 bw)
> > {
> >       struct resctrl_hw_ctrl *hw_ctrl =3D resctrl_to_arch_ctrl(ctrl);
> >
> >       if (!hw_ctrl->valid_range)
> >               return true;
> >
> >       return hw_ctrl->valid_range(r, ctrl, bw);
> > }
> >
> > hw_ctrl->valid_range =3D erdt_valid_range;
> >
> > erdt_valid_range()
> > {
> >       /* Do the ERDT-specific min/max/opt sanity check. */
> > }
> As mentioned in the final remaining open listed in the cover letter I als=
o
> believe that this is a check that should be done by the architecture and
> your implementation confirms this. The concern I highlighted there is tha=
t
> resctrl filesystem thus cannot guarantee a consistent interface to the us=
er
> here. For example, MPAM may return "success" when MIN is larger than MAX =
while
> x86 returns a failure.
>
> Reinette
>
