Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796140140;
	b=JpM9YKtK/hNZScgtkypPZxhFeTZBLII1EoAXrHbwrVnB8A2dYIAsGQoixCYy5BuxomMh
	 xyFEVonQrUPasOI5RHAuP+qTZHAMolnb8DxGrDBvPpwv7oFzpPpPtunWtZ+CxfK77B3eZ
	 tQkPZwjz/knwjVDHGChmifV9x60mKl1x/06OOlQ+x6ZWgiWK6ve4V6z79YuGI+mUowo3D
	 hP6kcdexHc5dYbLU7p0fmPHixnSqUyaQpQfKocEq0zl593dQev0acCnxUEN7QUUAwNdll
	 gNGKZ1TNA0NFysjFqhtzHKXqwhbbHOMicTR5WC87fnCFeXbdO7wYs4RZcZ+BqTYM6ag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796140140;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=R7SC3lWJ9wuu3H+d2K55/FDy6GovIHQl2s6O8ASQvOk=;
	b=Wvt0kFLML2Sk3pbApYLLWBbX5qS5rcE+bCmbgsI+TvplzKuFFiYWZj9K8Xb6jXUB3SD9
	 MywhquvEeV2YOMzvlx/NqkDKAVFl8BsR4vgqOGPXArOX2qpTRdURcg7GLx5Bpy/M9T1g9
	 S4NHVvlfAA5d20/AzURM0zbLhSXkx3KxmABlzqb+nV4PMBVaUaPN96blBMW4EAVsZiDIH
	 VYI9Skc1MUhAcsjFjN9A7RRGyODClbHQxyVJjANJjSLZe/HmC/TyZXvzeFDR1ZyiqbGcQ
	 +f3eMsHjCUZCy5rjl6sUMRR8a8YNnoL6Hsb6V/rxMAfIW8zHBtKHXziB3mUdTyncg5Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b9qHKZZH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E469D606A325
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 15:48:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E469D606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b9qHKZZH
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6b86bbce3d1so15999522a12.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 07:48:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796140137; cv=none;
        d=google.com; s=arc-20260327;
        b=YMd3lpG7Btp8rngmPhyhhoDsuEJk8Wb/DC0t02V54kPCMqBMLIdgUlVE2vNPQlBYUD
         IO0U8gJtWIEJ56Oi6UAm3ktEGJeSKupG5d+ta4ZKYN9oSCbHrhdytxK9WLwmix6iyLkY
         3N82NxyykjDakvtEKXS+tH6i0F1WEcNSo5nHQMkH3biJN2OXJ+spHs/2Tec+8zd7kT0z
         F4M6P64DikQ/YQIdTFp17bZyOfYbfE7E8RiDwELeOzitHYPLsamIdr38jhHqaCvSKwCG
         Q1IW7lSOJF8tUopjFTUr8V1N3KJXmWSrFpXlgs8l59pE/U8DeP8vxF/KzkzugdGTxYb/
         bfJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=R7SC3lWJ9wuu3H+d2K55/FDy6GovIHQl2s6O8ASQvOk=;
        fh=YZrpvE7IRzwa+ckt+lzzN9RkySJgKhClGMKW/6pPEwU=;
        b=ESb0znMiKPazXZ7PFpfxEvz4DyDw+TngctOsCIQ1BeJjhoXW+2Y97/6aC14yqajqmi
         8W4S4152hE58opG99AoQnXUvQ0dhxMZVG7+HaUMLgyN9E66VKaeHlyuWk03u/6pFJGa+
         TkraeHvZtwm00tM54glZ7xnoGpZxwGLHJPKNH68Rm8UO5jAlGwwO/m48UotH79Y0gaTc
         U/6o86UFgd2rQR9GSrd78LWsml/hzUZgOnr/pylo0BnJVAiXfBFYXF1VetRPf8VR8TnR
         mV64GD1Ao3SuQeQtMHMg/+KKcR9spLGSunOz7yyp1Mpl64HrBenoIbsiKHHalROqLhIr
         p4qA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796140137; x=1796744937; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R7SC3lWJ9wuu3H+d2K55/FDy6GovIHQl2s6O8ASQvOk=;
        b=b9qHKZZH9AKIqaePOXLXkRXQ/2XqBa+w4vi7Ye8eZa9tVs0iLtMLO4moiTnvgr7y6g
         8F4kcg18WKrwdvCDDYfNErQu4Q7YtukGqCgomrRIC7Iqr+475nVk59+q3HYH86FidS6Z
         eI8rTqJETMXvc5JmiVLbtExHnnwtUTG05G3nzJWoCtOIciqmDpW/EBwArvDrT6nrrGkW
         M5n9EXjyLT3/3P25zqDE5ujaxjeQkoxXb6ONCDSz/8zmyy3UrqSChm+Dd1256Gqigt/e
         cMZJSdGOrRHCV1NgicG6nVXgU0iQn9LRXpHGldlFFtmd/jp0jPxRvCIGaSAhpEiC0AMA
         0eNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796140137; x=1796744937;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=R7SC3lWJ9wuu3H+d2K55/FDy6GovIHQl2s6O8ASQvOk=;
        b=zXpRXMvSY5zsgDpUjk65FsnjalYiw7C6BwYEyc/A3A8HJ+diBND502+ZZ2lD9AzWwm
         VLXWJLcJ7AWmlfFZapPBfWtlvij3tlOYs79amPrseiAiseOClj+tKuWcCI/SnvLXrQhz
         XKGFiBibNiHSx4GQPnjCAoRjvSmO15L2mN6TBdzyUrb7+mi1u/i5jboaSVzgZvJs13b2
         40w8i/tUtjc7WRtRdSvnjq4jm6t14Zj+UmbUhDD3mz3iNb7A5830KTZyZFkRFPfQAysY
         2t6wUMbxz2t8MJFTosHUxEGvOPzk6NYQzTVLVlA0gNfsZauKwjvDR73WPXKeGm7GPfT1
         GcUg==
X-Forwarded-Encrypted: i=1; AL+hErFCL5oO8F51hSKbhYdVvXr7//qjdEpzYaXkJO8h01C21BvcTKJCSNCW/XOgsAUecE4UOgCuiFyOCQdBwLw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/FSQM+9DwdXmDp1CaTOH0WaSA7bXJxlmHuX80cFaRYKstMPG02
	hmvisNtauw/d5p4Ygy3dzDH4IXdn1aKFgjv8QFffq+p6zpFjakCNi/mKcx6Pwuc6k3P8ybvx82Z
	6sbBM89fhhzkoHkRCUApBpBABHLblwTs=
X-Gm-Gg: AZFdTZdV+ZwGO7JQqOO/8VwLt74t6xt1sKuV5+G14ZR+uAaWYXBcLUKJ0tBc5xtEwzS
	sWltRoPwktarqkAQYvSYaE226u0PjBUq1a5trVufMO8joJPXLGR48dxl3uDClsCV9eRb9ZhVeY5
	rflP78SczArJNKv+MJdGpkf6U5nt4EHyq9xysYltcgvJ5tI0PE5vc056xDqb5UjKXTs2/jpYdZb
	vWGElNAvVqRJt80TqsgoDF+oFuI+yFurS4dsCyWoH+Blh5YrkUJ1Svg8i07FlscbD6z5/PBeSZE
	WgSN40ziXtPQ4Wx3SOw0vRLWwQYivO1Rxgc5zFs67XTO9Zbtc/drsCb4y3L688UYOw8t5Eah2Bz
	AozzXt0BM7PyivRU1LJJJiXYDedsetjnJjVGxDOLW9lIRX/BrG+PEdD2I
X-Received: by 2002:aa7:db4b:0:b0:6b3:c089:5806 with SMTP id
 4fb4d7f45d1cf-6ba37c7bea7mr18823509a12.4.1796140137370; Tue, 01 Dec 2026
 07:48:57 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261119-b4-rockchip-pcie-hib-v1-1-05df24cc77e6@iav.lv>
 <CANAwSgRaHubdh8o5Zd3k5Sa_jf5fWuEuCXqbQu7gGL71MwC+8g@mail.gmail.com>
 <20261119-re-anand-rockchip-hib-rails@iav.lv> <CANAwSgSs75e6ACaP-bw_JGJ1=VrMGmvduDCx6HMhXSmLsOJddg@mail.gmail.com>
In-Reply-To: <CANAwSgSs75e6ACaP-bw_JGJ1=VrMGmvduDCx6HMhXSmLsOJddg@mail.gmail.com>
From: Anand Moon <linux.amoon@gmail.com>
Date: Tue, 1 Dec 2026 21:18:39 +0530
X-Gm-Features: Aa3M54r5Fj_kTFXof30h4-4Olweua9OHWb47UKVSSb3Cx0_If3yCoWgWm9WOlzg
Message-ID: <CANAwSgQ71TH6Y5oxsT4ztbFsZeUZ9Rt3PKSHNjcttwWdEnmCTw@mail.gmail.com>
Subject: Re: [PATCH] PCI: rockchip-host: Support hibernation with endpoints in D0
To: Igor Velkov <iav@iav.lv>
Cc: Shawn Lin <shawn.lin@rock-chips.com>, Manivannan Sadhasivam <mani@kernel.org>, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
	Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org, 
	Heiko Stuebner <heiko@sntech.de>, linux-rockchip@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Rob Herring <robh@kernel.org>
Content-Type: text/plain; charset="UTF-8"

Hi Igor.

On Thu, 19 Nov 2026 at 13:33, Anand Moon <linux.amoon@gmail.com> wrote:
>
> Hi Igor,
>
> On Thu, 19 Nov 2026 at 11:54, Igor Velkov <iav@iav.lv> wrote:
> >
> > On Thu, 19 Nov 2026, Anand Moon wrote:
> > > It looks like we aren't disabling all the PCIe regulators (0.9V, 1.8V,
> > > 3.3V, and 12V)
> > > during suspend and re-enabling them during resume.
> > > Shouldn't we power down all of them on suspend and bring them back up on resume?
> >
> > This patch keeps the rails as they are: suspend_noirq() already turns
> > off only vpcie0v9, and the other rails stay on from probe to remove.
> > The 3.3 V and 12 V rails power the endpoint; cutting them in suspend
> > loses the state that the PCI core and the endpoint driver expect to
> > keep in D3hot. Doing that would be a separate change.
> >
> Makes sense. Thanks
> I will check the disable and enable regulators to help with this issue
> and will update you.
> > --
Since we tear down the clocks and PHY on suspend, we should also assert PERST#
before cutting endpoint power and clocks, and disable all PCIe
regulators to keep
their enable reference counts balanced across suspend/resume.

Could you give this patch a try? My RK3399 dev board is currently broken,
so I can't test it myself.

$ git diff drivers/pci/controller/pcie-rockchip-host.c
diff --git a/drivers/pci/controller/pcie-rockchip-host.c
b/drivers/pci/controller/pcie-rockchip-host.c
index 5b071bdc4f90..ef5626c145d6 100644
--- a/drivers/pci/controller/pcie-rockchip-host.c
+++ b/drivers/pci/controller/pcie-rockchip-host.c
@@ -841,6 +841,16 @@ static int rockchip_pcie_wait_l2(struct
rockchip_pcie *rockchip)
        return 0;
 }

+static void rockchip_pcie_put_vpcie(struct rockchip_pcie *rockchip)
+{
+       regulator_disable(rockchip->vpcie0v9);
+       regulator_disable(rockchip->vpcie1v8);
+       if (!IS_ERR(rockchip->vpcie3v3))
+               regulator_disable(rockchip->vpcie3v3);
+       if (!IS_ERR(rockchip->vpcie12v))
+               regulator_disable(rockchip->vpcie12v);
+}
+
 static int rockchip_pcie_suspend_noirq(struct device *dev)
 {
        struct rockchip_pcie *rockchip = dev_get_drvdata(dev);
@@ -857,13 +867,17 @@ static int rockchip_pcie_suspend_noirq(struct device *dev)
                return ret;
        }

+       /* Assert PERST# before cutting endpoint power and clocks */
+       gpiod_set_value_cansleep(rockchip->ep_gpio, 0);
+
        rockchip_pcie_deinit_phys(rockchip);

        rockchip_pcie_disable_clocks(rockchip);

-       regulator_disable(rockchip->vpcie0v9);
+       /* Disable ALL PCIe regulators (0.9V, 1.8V, 3.3V, 12V) */
+       rockchip_pcie_put_vpcie(rockchip);

-       return ret;
+       return 0;
 }

 static int rockchip_pcie_resume_noirq(struct device *dev)
@@ -871,16 +885,18 @@ static int rockchip_pcie_resume_noirq(struct device *dev)
        struct rockchip_pcie *rockchip = dev_get_drvdata(dev);
        int err;

-       err = regulator_enable(rockchip->vpcie0v9);
+       /* Re-enable ALL PCIe regulators first (12V -> 3.3V -> 1.8V -> 0.9V) */
+       err = rockchip_pcie_set_vpcie(rockchip);
        if (err) {
-               dev_err(dev, "fail to enable vpcie0v9 regulator\n");
+               dev_err(dev, "failed to set vpcie regulator\n");
                return err;
        }

        err = rockchip_pcie_enable_clocks(rockchip);
        if (err)
-               goto err_disable_0v9;
+               goto err_disable_vpcie;

+       /* Re-initialize PHY, release PERST#, and train PCIe link */
        err = rockchip_pcie_host_init_port(rockchip);
        if (err)
                goto err_pcie_resume;
@@ -899,8 +915,8 @@ static int rockchip_pcie_resume_noirq(struct device *dev)
        rockchip_pcie_deinit_phys(rockchip);
 err_pcie_resume:
        rockchip_pcie_disable_clocks(rockchip);
-err_disable_0v9:
-       regulator_disable(rockchip->vpcie0v9);
+err_disable_vpcie:
+       rockchip_pcie_put_vpcie(rockchip);
        return err;
 }

> > Igor Velkov <iav@iav.lv>
>
> Thanks
> -Anand

Thanks
-Anand-
