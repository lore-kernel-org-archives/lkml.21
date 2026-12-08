Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796746533;
	b=CFSgWu26gOR00qpgWfhdeAyrUqCYwJfodxRxgHJ7aKf8yDq+rEqgv0ihnA3fBzBErUeb
	 6qECcpd3CqofzEjCQS5iVl8heavNAXGmU/KLF5zKa4/qoFoC/kCCyhKaWlAjdudydo8w4
	 Nf5XDEAk7zpuRQSXhkEGKNJ5k0EeBe4MyALSP+VL6RnLfM3q6X1rSNJOM0jLLG7QjMIkS
	 o9Y8Mzfs1HEjXgmAGKpcqhDc97c3e+6GUdfZjEdTY+spoHUEhJoQKyPau+riUbQmBg/fh
	 4w/1r+CO9ehDbtTpGlxJ+foBWtYS+nTLoRrS86lWbmThTXU0klgHyiWZFgoP0Z8Kq4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746533;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 From:To:Cc:Subject:X-Mailer:References:In-Reply-To;
	bh=7mrgPGTjl36iHVLTROmWsLlbkScvcpiR6x1AuvUEo9k=;
	b=i7b5g/uj8CKkMOwWqhi+AcvQ7NeQepoGeEav4tyeDGGDWUry0snCVURXPF/T9kr9iIXs
	 YiaNrOOcLHtQaYdFX7bx50LgubFREf7SJjddpQ+kBDF7D2FBZAStbc0Va3TNIxNgHncE8
	 q10L6/ecf8HC40lfX1WEdiM2arXiY/026VOKOxVP95q4jOshBf34kCywnW2xfQw3Am/mk
	 rZiUVhX6diRHMDpaSHGSYP7TIhMEQmsJkX/XDkB9IZZs7hyP0dxh5xFbjyHnedc0VyW2X
	 YULdboH7fvXuVMLqFeyT+xEV2JWoIxWwmtwTMRuPPAbyJACbEwh0sgUbZgtRiyT1M3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nSK1s921;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D728C606A330
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 16:15:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D728C606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nSK1s921
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b5e3f5d4b7so706062c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 08:15:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796746532; x=1797351332; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7mrgPGTjl36iHVLTROmWsLlbkScvcpiR6x1AuvUEo9k=;
        b=nSK1s921KlsB3zsBJ5mM/7rGZwM50CIyKsHNwLJL1Vh0U3OZsKukVKS83zuJ04DQf9
         xVJrn1fAonKZv9BhL9jH6h36K26nN9CKY1fC8FNhBMN7l+N/XZsY8ZL7QmH8gqwq/qUt
         +eQvKiqCvq38Cyh+FoAXmvKbvNZF5UAreUQ/lQL6scCzjKYl/1wx2UDU1KR9VETWyRk8
         CMen7ftSYdKgOxQM36o2YO0GklrsAW7Ksx9azknPjkk9vhQUrQDVhi2m97IqTHeMdBrw
         xKwD/A23YfNoyyGqeMMzWPvtcG7Ufjk4FwqJRev4FlB8U/UokbtyYprMmLdNPDCUsG2h
         4cRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796746532; x=1797351332;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7mrgPGTjl36iHVLTROmWsLlbkScvcpiR6x1AuvUEo9k=;
        b=T3H/fFM3Gju+0rYQ/d8K4u/LTvjaGBgi3SMTzF+IIL0aD+a56HtPd+bNFkOvdsUV1y
         qj/fosfpU6irebzEadE3C3uZPTrUZnRpgZNzYf41JEFqbyoiUvAMPr1Kdmj4hUM/8Ozk
         TNHI70dSbINC2Q5igg9KY89Uk//6gqN/JsBADC39eZRHLZ+IVwp2oh0RTxGs4Y8TRlk3
         L7erW7m6Y4/NV5aVJKdTGzGJm81trgCB4fzrmqQpzIxNMNB0cMGu1IRC/gI9mnMe1g1b
         aM8ChOrZf3SV0R7bBCOazILDcUs3TFiRaipmUlHnaonvC8ZcqMfqfcjmoUoYJNQTVjX3
         PNlA==
X-Forwarded-Encrypted: i=1; AL+hErGxVyFciZ8cf3dZ+NzH5P1nyRjl3805A14/zFseqq3nTWbyuMCUw8VTmrxBtWdJP5yq/B2MTK73aIpEMPc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+giF64nHOjWPORsqb9LmNYn1owWyt9W4FSM+7+q0sW/FhH5o6h
	+oKHQBlaS47QX7NikxHw1/UoKY+Dr5bjifMzdEhEqoXWHCZKvoJ9oTI=
X-Gm-Gg: AZFdTZeFsAA91wnaP6rWHL00j58+a01CVL3Q64VwCWrkX4fmW9zhzw75G3G7IJHkW14
	QT+QW2+0eHvhPOMjvfqz/8Own1rHSIkbKnJaKM40Njt/mycMM9mC4ytbUUDL5e+OUcRkZVv8vAb
	Em2/QwJ/Javre7Le78tYIGfLa/jdu4Qq+8FL+1JwT+q1ZqOKFUlnbnaTNxg3XqstEtKqY/WVdu7
	75N+BnW1hwbzc8eLLjwo0rqegv/MzEmM1zyoK+fGSgqP4zC9tKOA4IT2lNNHuJbUp+plQEoec2m
	j5l0/CI9iJ/OHf43OHa8AhGUz/C2qdaJpjlrNPfRzNAgCtph3MTr3yBr3exTOyaDY3JgdO/8l3J
	LCnBhYDzrgTMJ1MenJEU33qC4cFtSqhYwZxn2fw+sFiMFFssvH/mGVKCLDm5cG/qkCEEPdEaTNp
	mbLoVL2ADwnvtcUNQ0LYo8nmuGMifl8cQdfQ97vs2nqblIOW+T2Or9fLvQTXX+FnFsuzTn+PdOo
	tQVQ127YP9jMNwXAhZapTb0CUCy/l+L1x3d+alMVHz9ffcWdjXYo7xF5mXLLqP/GKR3j26t/VYU
	g1VyKI5mGYJ/PtOAcq/KRo2zpUrJNtF2qsDRBx9QgN9NBfwhaEiR0O0N9z3AXJg91k5hjBQ/Yun
	/EcHox4A85BtM6Ggm4uUKQqFG
X-Received: by 2002:a05:701b:231b:b0:1b2:67f9:43cb with SMTP id a92af1059eb24-1b5f3859a6cmr2655473c88.17.1796746531845;
        Tue, 08 Dec 2026 08:15:31 -0800 (PST)
Received: from localhost ([186.158.238.108])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6487115sm43578189c88.15.2026.12.08.08.15.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 08:15:31 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 13:15:26 -0300
Message-Id: <DNFHHJ607RXV.155FQVKFOTYCI@gmail.com>
From: =?utf-8?q?Nicol=C3=A1s_Antinori?= <nico.antinori.7@gmail.com>
To: =?utf-8?q?Nicol=C3=A1s_Antinori?= <nico.antinori.7@gmail.com>, "Miguel
 Ojeda" <ojeda@kernel.org>, "Danilo Krummrich" <dakr@kernel.org>
Cc: "Alexandre Courbot" <acourbot@nvidia.com>, "Alice Ryhl"
 <aliceryhl@google.com>, "Andreas Hindborg" <a.hindborg@kernel.org>, "Benno
 Lossin" <lossin@kernel.org>, =?utf-8?q?Bj=C3=B6rn_Roy_Baron?=
 <bjorn3_gh@protonmail.com>, "Boqun Feng" <boqun@kernel.org>, "Daniel
 Almeida" <daniel.almeida@collabora.com>, "Gary Guo" <gary@garyguo.net>,
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, "Tamir Duberstein"
 <tamird@kernel.org>, "Trevor Gross" <tmgross@umich.edu>,
 <k@chaosmail.tech>, <asahi@lists.linux.dev>,
 <linux-kernel@vger.kernel.org>, <rust-for-linux@vger.kernel.org>
Subject: Re: [RFC PATCH 0/2] add platform device registration abstractions
X-Mailer: aerc 0.20.0
References: <cover.1796745115.git.nico.antinori.7@gmail.com>
In-Reply-To: <cover.1796745115.git.nico.antinori.7@gmail.com>

On Tue Dec 8, 2026 at 1:09 PM -03, Nicol=C3=A1s Antinori wrote:
> The implementation was tested with a mock module and devices an in the
> Asahi tree as well with a M3 MBP. I will reply to this message with the
> code of the mock module and the logs to keep the cover letter concise.

Tested on a Raspberry Pi b3+. Here are the logs (I added some prints in
the Drop implementation of Registration that are not present in the
series, also removed timestamps from dmesg):

$ sudo modprobe ./test_subdevices.ko
rust_platform_subdevice_parent rust_platform_subdevice_parent.2.auto: paren=
t probe
rust_platform_subdevice_child rust_platform_subdevice_child.3.auto: child p=
robe with Some(ChildDeviceData { _channel: 1, _endpoint: 11 })
rust_platform_subdevice_child rust_platform_subdevice_child.4.auto: child p=
robe with Some(ChildDeviceData { _channel: 2, _endpoint: 12 })
rust_platform_subdevice_child rust_platform_subdevice_child.5.auto: child p=
robe with Some(ChildDeviceData { _channel: 3, _endpoint: 13 })
rust_platform_subdevice_parent rust_platform_subdevice_parent.2.auto: finis=
hed parent probe

$ echo -n "rust_platform_subdevice_child.3.auto" | sudo tee /sys/bus/platfo=
rm/devices/rust_platform_subdevice_child.3.auto/driver/unbind
rust_platform_subdevice_child rust_platform_subdevice_child.3.auto: rust_pl=
atform_subdevice_test: child unbind with Some(ChildDeviceData { _channel: 1=
, _endpoint: 11 })

$ sudo rmmod test_subdevices
rust_platform_subdevice_parent rust_platform_subdevice_parent.2.auto: rust_=
platform_subdevice_test: parent unbind
platform rust_platform_subdevice_child.3.auto: Unregistering...
rust_kernel: Unregistered device
rust_platform_subdevice_child rust_platform_subdevice_child.4.auto: Unregis=
tering...
rust_platform_subdevice_child rust_platform_subdevice_child.4.auto: rust_pl=
atform_subdevice_test: child unbind with Some(ChildDeviceData { _channel: 2=
, _endpoint: 12 })
rust_kernel: Unregistered device
rust_platform_subdevice_child rust_platform_subdevice_child.5.auto: Unregis=
tering...
rust_platform_subdevice_child rust_platform_subdevice_child.5.auto: rust_pl=
atform_subdevice_test: child unbind with Some(ChildDeviceData { _channel: 3=
, _endpoint: 13 })
rust_kernel: Unregistered device
platform rust_platform_subdevice_parent.2.auto: Unregistering...
rust_kernel: Unregistered device

And the code:

use kernel::{
    device::Core,
    driver,
    platform::{self, Child, PlatformDeviceId, PlatformDeviceInfo, Registrat=
ion, Root},
    prelude::*,
};

const PARENT_DRIVER_NAME: &CStr =3D c"rust_platform_subdevice_parent";
const CHILD_DRIVER_NAME: &CStr =3D c"rust_platform_subdevice_child";

#[allow(missing_docs)]
#[derive(Clone, Copy, PartialEq, Eq, Debug)]
#[repr(C)]
pub struct ChildDeviceData {
    pub _channel: u32,
    pub _endpoint: u8,
}

struct ChildDriver;

impl platform::Driver for ChildDriver {
    type IdInfo =3D ();
    type Data<'bound> =3D ();

    fn probe<'bound>(
        pdev: &'bound platform::Device<Core<'_>>,
        _id_info: Option<&'bound Self::IdInfo>,
    ) -> impl PinInit<Self::Data<'bound>, Error> + 'bound {
        // SAFETY: Registered as `ChildDeviceData` in the parent
        let data =3D unsafe { pdev.platform_data::<ChildDeviceData>() };
        dev_info!(pdev, "child probe with {data:?}\n");
        Ok(())
    }

    fn unbind<'bound>(pdev: &'bound platform::Device<Core<'_>>, _this: Pin<=
&Self::Data<'bound>>) {
        // SAFETY: Registered as `ChildDeviceData` in the parent
        let data =3D unsafe { pdev.platform_data::<ChildDeviceData>() };
        dev_info!(
            pdev,
            "rust_platform_subdevice_test: child unbind with {data:?}\n"
        );
    }
}

struct ParentDriver {
    _children: KVec<platform::Registration>,
}

impl platform::Driver for ParentDriver {
    type IdInfo =3D ();
    type Data<'bound> =3D Self;

    fn probe<'bound>(
        pdev: &'bound platform::Device<Core<'_>>,
        _id_info: Option<&'bound Self::IdInfo>,
    ) -> impl PinInit<Self::Data<'bound>, Error> + 'bound {
        dev_info!(pdev, "parent probe\n");
        let mut children =3D KVec::new();
        for i in 1..=3D3 {
            let data =3D ChildDeviceData {
                _channel: i,
                _endpoint: (i + 10) as u8,
            };
            let info =3D PlatformDeviceInfo::<'_, Child<'_, _>>::new(
                CHILD_DRIVER_NAME,
                PlatformDeviceId::Auto,
                pdev.as_ref(),
            )
            .set_data(&data);
            children.push(Registration::try_new_full(info)?, GFP_KERNEL)?;
        }
        dev_info!(pdev, "finished parent probe\n");
        Ok(ParentDriver {
            _children: children,
        })
    }
    fn unbind<'bound>(pdev: &'bound platform::Device<Core<'_>>, _this: Pin<=
&Self::Data<'bound>>) {
        dev_info!(pdev, "rust_platform_subdevice_test: parent unbind\n");
    }
}

struct SampleModule {
    _parent_driver: Pin<KBox<driver::Registration<platform::Adapter<ParentD=
river>>>>,
    _child_driver: Pin<KBox<driver::Registration<platform::Adapter<ChildDri=
ver>>>>,
    _parent_device: platform::Registration,
}

impl kernel::Module for SampleModule {
    fn init(module: &'static ThisModule) -> Result<Self> {
        let child_driver =3D KBox::pin_init(
            driver::Registration::<platform::Adapter<ChildDriver>>::new(CHI=
LD_DRIVER_NAME, module),
            GFP_KERNEL,
        )?;

        let parent_driver =3D KBox::pin_init(
            driver::Registration::<platform::Adapter<ParentDriver>>::new(
                PARENT_DRIVER_NAME,
                module,
            ),
            GFP_KERNEL,
        )?;

        let info =3D PlatformDeviceInfo::<'_, Root>::new(PARENT_DRIVER_NAME=
, PlatformDeviceId::Auto);
        let parent_reg =3D platform::Registration::try_new_full(info)?;

        Ok(Self {
            _parent_driver: parent_driver,
            _child_driver: child_driver,
            _parent_device: parent_reg,
        })
    }
}

module! {
    type: SampleModule,
    name: "rust_platform_subdevice_test",
    authors: ["Nicolas Antinori"],
    description: "Rust platform subdevice registration sample",
    license: "GPL",
}

