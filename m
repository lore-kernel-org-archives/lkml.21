Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796291894;
	b=yvXBd7vwKXEaiZEt3qDDIiOptr1XgOrMxMpeF/RTyqthbr3lXAuEo2VZ+A5iTU6bA6ab
	 FQT798zzB6JIxT2XupQ69XZ3Kubl48exkJwkttTUvuOu3srPvGoFKZvxceCNp1mTAi9gl
	 jOUpSoQLWfPYnIcpmoGZWhZlpY+uTXnJdWoiAAh3IJASCVZ+ENITv5+I5wn+ztB1EXpSG
	 n9Fc6lKAAse1jRGEALU8vODjou3O6zhUVFBBsmjQHhgOLLN4Cg7Iepd2VFsDwX4xh5+F6
	 HWjWMzqPkxWN/XqIGSRHb/wTQ/boHc0Ctol4FbdCeMwT91/ZXWXlmOI20f3XYmYFP+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796291894;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=/P991hrat8Oyo1ahF3nHLHjy0OXonyBVwBgHfyd5wwc=;
	b=NGhZ74lyl2G3RnGErsAy5ceLOBrgcqf/bBsCvp7zNtbmkpCXICAvE5e7vhv3GkstKioo
	 x0ZuzUPAs5XDn5Hn1uCNjutJS4Kk0WMVNMIHoHm1OXkTWCOJvCoe5LtTcTsWCpb68rCcH
	 ocsFizTWgjRj0Xgbu4eXburGxlXctDFbUwDHwtZVS5r/8C3GvCp7G4OAuwOfUY7EET6v+
	 eou2a1kNyhvwWzAgYOXJq6UoHNVxGuJn0hwii5ccLaFXnwFrwx2x8NvreO7ke9Eg0MHZ1
	 13XntCAGshcmJeZHVOPc3x+ADPL+6iPkE7Eh1apphAAHGxykkwpa+uKISe4vfTWI1gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n7es+Wii;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59B94606A698;
	Thu,  3 Dec 2026 09:58:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n7es+Wii
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 620521F00923;
	Thu,  3 Dec 2026 09:58:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796291893;
	bh=/P991hrat8Oyo1ahF3nHLHjy0OXonyBVwBgHfyd5wwc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=n7es+WiiR4eVqK99G4agrAL8QnIMEU8O4ro2z/Enfzhk5yS3jn+GAFW0PGex6xwxk
	 ye2ooi7HNWmBZ/h0PJEcCglfGwEcwPFzkfiK0EfbfNvWCLU/aeEed74cUO+0LunP15
	 Xkw7whRsMC5GbhM2vhJdaxfyGeJW+Ccxu5Azdg0ZQ6SyKAwjxqQbteFRgUWFCGxeh0
	 ZC6cB4i0L+LKAKYodeIPjZFjJa5gLOr9tLPIWWLYOaHPR/gn5oa5IDpst3XhQvD+az
	 QdkmWn3kq5c4X5Ql7vIp3ooXv3daaeTEV41pXccvy4CGtc2t6Zp9NK6ARSGce3bbJW
	 pUuP0fHv103qw==
From: Drew Fustini <fustini@kernel.org>
Date: Thu, 03 Dec 2026 01:57:04 -0800
Subject: [PATCH v13 3/5] riscv_cbqri: Make RESCTRL_FS available on RISC-V
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-dfustini-atl-sc-cbqri-dt-v13-3-eaa688b1624c@kernel.org>
References: <20261203-dfustini-atl-sc-cbqri-dt-v13-0-eaa688b1624c@kernel.org>
In-Reply-To: <20261203-dfustini-atl-sc-cbqri-dt-v13-0-eaa688b1624c@kernel.org>
To: Adrien Ricciardi <aricciardi@baylibre.com>, 
 Alexandre Ghiti <alex@ghiti.fr>, Albert Ou <aou@eecs.berkeley.edu>, 
 Atish Patra <atish.patra@linux.dev>, Babu Moger <babu.moger@amd.com>, 
 Ben Horgan <ben.horgan@arm.com>, Borislav Petkov <bp@alien8.de>, 
 Chen Pei <cp0613@linux.alibaba.com>, 
 Conor Dooley <conor.dooley@microchip.com>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Dave Hansen <dave.hansen@linux.intel.com>, 
 Dave Martin <Dave.Martin@arm.com>, Fenghua Yu <fenghuay@nvidia.com>, 
 Gong Shuai <gong.shuai@sanechips.com.cn>, Gong Shuai <gsh517@gmail.com>, 
 guo.wenjia23@zte.com.cn, James Morse <james.morse@arm.com>, 
 =?utf-8?q?Kornel_Dul=C4=99ba?= <mindal@semihalf.com>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, liu.qingtao2@zte.com.cn, 
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Paul Walmsley <pjw@kernel.org>, 
 Peter Newman <peternewman@google.com>, 
 =?utf-8?q?Radim_Kr=C4=8Dm=C3=A1=C5=99?= <radim.krcmar@oss.qualcomm.com>, 
 Reinette Chatre <reinette.chatre@intel.com>, Rob Herring <robh@kernel.org>, 
 Samuel Holland <samuel.holland@sifive.com>, 
 Sunil V L <sunilvl@oss.qualcomm.com>, Tony Luck <tony.luck@intel.com>, 
 Weiwei Li <liwei1518@gmail.com>, yunhui cui <cuiyunhui@bytedance.com>, 
 Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>, 
 Drew Fustini <fustini@kernel.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>, 
 Jonathan Cameron <jic23@kernel.org>, 
 Shaopeng Tan <tan.shaopeng@jp.fujitsu.com>, 
 Zeng Heng <zengheng@picoheart.com>, linux-kernel@vger.kernel.org, 
 linux-riscv@lists.infradead.org, x86@kernel.org, devicetree@vger.kernel.org, 
 linux-doc@vger.kernel.org
X-Mailer: b4 0.16-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1389; i=fustini@kernel.org;
 h=from:subject:message-id; bh=Kg6rpxTlJdkSj7yuiDdY4vBL3H2eoxbKJOWnbQ1hQmc=;
 b=owGbwMvMwCV2+43O4ZsaG3kYT6slMWQL2hp11mfrSr+ZvCLw4g+hQM2Sq+eTD13Y+0Ri4araL
 5Ht2jEBHaUsDGJcDLJiiiybPuRdWOIV+nXB/BfbYOawMoEMYeDiFICJLEtgZHi/mPOxRo3wdt7j
 TyUDvmjuz50c33hXw/T2t7T46ChJnTqGv0JNnjYVt/LL2lV/+2jsCFmcuFjmzBNVOZHve8oUNS+
 /5gUA
X-Developer-Key: i=fustini@kernel.org; a=openpgp;
 fpr=1B6F948213EA489734F3997035D5CD577C1E6010

Enough CBQRI support is now present to enable ARCH_HAS_CPU_RESCTRL.
Have RISCV_CBQRI select it so that RESCTRL_FS can be enabled on
RISC-V, and default RISCV_CBQRI to y. RISCV_ISA_SSQOSID is default n,
so this only affects kernels where the user has already opted into
Ssqosid, and on those the CBQRI support is what makes the extension
useful.

This is a separate patch so that no commit makes RESCTRL_FS selectable
before the resctrl glue it depends on exists. Enabling the resctrl
filesystem itself stays a user choice under MISC_FILESYSTEMS.

Tested-by: Chen Pei <cp0613@linux.alibaba.com>
Reviewed-by: Sunil V L <sunilvl@oss.qualcomm.com>
Tested-by: Zeng Heng <zengheng@picoheart.com>
Reviewed-by: Zeng Heng <zengheng@picoheart.com>
Signed-off-by: Drew Fustini <fustini@kernel.org>
---
 drivers/resctrl/Kconfig | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/resctrl/Kconfig b/drivers/resctrl/Kconfig
index 0d7ca2dec308..ed2e4bedb21b 100644
--- a/drivers/resctrl/Kconfig
+++ b/drivers/resctrl/Kconfig
@@ -35,6 +35,8 @@ config ARM64_MPAM_RESCTRL_FS
 menuconfig RISCV_CBQRI
 	bool "RISC-V CBQRI support"
 	depends on RISCV && RISCV_ISA_SSQOSID
+	select ARCH_HAS_CPU_RESCTRL
+	default y
 	help
 	  Capacity and Bandwidth QoS Register Interface (CBQRI) support for
 	  RISC-V cache QoS resources. CBQRI exposes cache capacity

-- 
2.43.0

