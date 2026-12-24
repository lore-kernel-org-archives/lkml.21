Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798118596;
	b=guqMjncHH6AfjeJZz/sNXhNeEY1Ppv1lCq9LoSgci/ZiKQQUUWRE27u1K6KUoFegviUZ
	 dCTm614ND1XYp/EM752TJTi7p2vkuTiC8pv0kaz7gx10RS6A83eDXAhmJW4982W63Ig8t
	 j3D4DzPY+c0iOJaM5f1C303ut25hkl9hB4/yu8rMb8NKipNmn9YhdcL8sxSW4ctIPFnRI
	 UbgAiue+9d5f4atouBb0P8Wcu+NcmDZnexKDTumWqe+5H7ElQxB4FlQ6MZUnIquNXkJZe
	 D7or8G6KJzYgSxirrkYkBnaYXY7VuYrpcIb/ynlqImFbAhTaIaoigYYgZ//cbL/00+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798118596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=D0X19CLRjvbAyAeQwVyks2/dHT91jB0JZtGY+/VAHCk=;
	b=qYsddp8lNSfu63bMurH0AWNg0mPBJUsZ4VR72S1zgbhvd3+S88bKQZdJp4sJSLMQR0L0
	 bRdUcKlYYvYNSTAJU2cZYi862LfJ09w/GUK2nZYcySJrOSDCNLtfSA3N7X/cqp5Z2VGY6
	 nb09MED2Y41APMuE3rFJTaSLiBEBHmw92MGT2BCH4vJPQ+j6D1iq/LxTlurq7VL2bafcf
	 5SesQExOco2kecVtbwbl+aM+9AHmifCyfI2231Xdx4ezjHWKFP0hiOh5PBU8+E1P1hbAr
	 8+OhFp3n0Pr4GxS3HVKehlSaTU1yERaYwJzohw72/GC1ml+tKha4NiG1T8AQsn0k04w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="K9mJ/fB4";
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87B23606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 13:23:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87B23606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K9mJ/fB4
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b9c1371301so1301601a91.3
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 05:23:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798118596; x=1798723396; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=D0X19CLRjvbAyAeQwVyks2/dHT91jB0JZtGY+/VAHCk=;
        b=K9mJ/fB4FPQcgfnaHvvZjZTlNzYxjmikYj1Y8pk4i/YwutrLpkwl9BXO+yfOmUoxIy
         PFjIW7D7OxYbIobJrDTbf8AfFw0lclLmV5Ed2v0mQMJ4Ux4euJbBC8FHbuH3mS29z7QV
         f11DqoN3MkpGBTsuXJcJrU6PjtJLdH1M3QoDMUcbOswhA0zHVqlqw3sUHomwtuhT0mM0
         K3FC+ucB4PN3AY/eK7NCjVFETuNNg2lflOCYuWi9O3HDTY13SV59qn0KxyNJYN8Q4axR
         TrB4GuyG5emabVXHW7/NyHnS0L7h8arKdI/dxSxEPSGKeKHtg4yBvyc2a1LXp7D69aSD
         788A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798118596; x=1798723396;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D0X19CLRjvbAyAeQwVyks2/dHT91jB0JZtGY+/VAHCk=;
        b=uFp3UgcOpU6egjoD+0x4qXjtGHiO1UMgiEICbX9A5qJ0KxsP2TTjyLtJPqDFRJnbqF
         H4WGuN3BlxEsz+CCv62Xdcx4esMGA/m/s7OjaqB7nyj+OqH9u9xPuWhCoVf42maE+UeU
         pDePj1MrqaFk+pVWrVU4+qBMRQXHtZzHm/CLyNCTDjtvJcoak6v0VY1I7B+zZaMnGhPv
         N/UqXlAPAT+fWLYFjJs+O00YKUrwX9SIgUQ+YWawqWqyIw6+S+kIFGmT0nd6TnOJ/C8b
         hn3jRk1mEMV9psiMX5uOR/rx/g213Ch3ngAxiS6y++3YPJtusH+JAzQstcfQMQWSWYIy
         H0Zg==
X-Forwarded-Encrypted: i=1; AL+hErHQqLyPhj2WJ1gCnZ/KsNlbI1T3YIeLL6DiXFxIl/kRdfsK2/uZXl2umaqwOaQpa+n8zOes1JSbirdqLLg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFtZEtaXxZ2eqKSLd41OdkPVJq3aP8EX/8/uVU/x7HFesZaCkXd
	GduFpKI77NcdNoclz1HeGd6P7zC+vDbPsTJVVkt30KX3PsIP6+Wd5QAo
X-Gm-Gg: AZFdTZd0JxhMNIDT03H8GeP+HldxOMIWN4i6FdDLpuQyT83O+7VpTio63F7YV9GW9DV
	iKGBncw9H7CPLNTJPiiDdaf02iqqma9VyZGIKZloEvkZc9zw41DwztPBf9f6Q+e/i9aLMx8/6PO
	2MtClo5vjfaXi/bfEZbCT2iMGszx5KhbWPWydavX29vp4e5LD/VFhJsvDKz1xdqEVq3Y3k5hkCy
	9j7M70ULVarPFSF2KeYOuv8RX/6e905Zs5RHV4szCpJJSvUZfWR5Amo4AM9c4ajuAC5uzrqVFEz
	d3p0BnK35Rh5ltG7yDMZIyzzsQpHc6kj6IhpSj1u5QaQF6uMmWg3RgTPiNsMvL1VV/6IeAqIOd1
	8ib2OcyD9kql8KfiMrxDzKbsSmNcgztfNDCwLHN+V2WjKEsRwGBqG82rVQJ0DQaESNWffUx/7N+
	0/KHO7cM3WxWSikrqHPbQ9kOl+Zp5S/uZeD0nyhs25jcriZVCeuGwYexF541aCL4n3A4Gt4pBpQ
	0qWjIFWaHuQNGki3HriSlCZapdwLED2GiJi0NZjbFUIG2UUxXHNZJPzKWMc5D2p8tqoYp/fy/VL
	40A8YBllBvnUQRS9DR/+UuJdXjG4IJpep9WRT2B2b3fK5enhdO+2ivq9e2o=
X-Received: by 2002:a17:90b:4a44:b0:3b8:a67d:ba5f with SMTP id 98e67ed59e1d1-3bbbb487c63mr6882031a91.15.1798118595743;
        Thu, 24 Dec 2026 05:23:15 -0800 (PST)
Received: from [192.168.29.85] ([2405:201:a414:19d6:26e4:d370:f06c:7003])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7c841951sm22534055a91.14.2026.12.24.05.23.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:23:15 -0800 (PST)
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
Subject: Re: [PATCH] drm/amd/display: fix USR retraining support check
From: mdshahid03@gmail.com
To: mdshahid03@gmail.com
Cc: austin.zheng@amd.com, jun.lei@amd.com, harry.wentland@amd.com, 
 sunpeng.li@amd.com, siqueira@igalia.com, alexander.deucher@amd.com, 
 christian.koenig@amd.com, airlied@gmail.com, simona@ffwll.ch, 
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <179552593350.187453.11405172136554803760.b4-reply@b4>
References: <20261101104727.141852-1-mdshahid03@gmail.com>
 <179433297650.153576.17456786292064820559.b4-reply@b4>
 <179552593350.187453.11405172136554803760.b4-reply@b4>
Date: Thu, 24 Dec 2026 18:52:58 +0530
Message-Id: <179811857824.11787.12639158291150651930.b4-reply@b4>
X-Mailer: b4 0.16.0

Hi,

Can i get some review comment on this patch.

Thanks
Shahid.
On 2026-11-24 18:42 +0530, mdshahid03@gmail.com wrote:
> Hi,
> 
> Could you please check this patch and give feedback.When time permits.
> 
> Thanks
> Shahid.
> 
> On 2026-11-10 23:19 +0530, mdshahid03@gmail.com wrote:
> > Hi ,
> > 
> > could you please review this patch and give your feedback ,when time
> > permits.
> > 
> > Thanks
> > Shahid.
> > 
> > On 2026-11-01 16:17 +0530, mdshahid03@gmail.com wrote:
> > > From: Mohammad Shahid <mdshahid03@gmail.com>
> > > 
> > > The USR retraining support check tests the address of
> > > USRRetrainingSupport[j] instead of its Boolean value.
> > > 
> > > Since the address of the array element is non-NULL,the
> > > condition can always true, even when USR retraining is
> > > required but not supported.
> > > 
> > > This issue is reported by script test_addr.cocci.
> > > 
> > > Signed-off-by: Mohammad Shahid <mdshahid03@gmail.com>
> > > ---
> > >  drivers/gpu/drm/amd/display/dc/dml2_0/display_mode_util.c | 2 +-
> > >  1 file changed, 1 insertion(+), 1 deletion(-)
> > > 
> > > diff --git a/drivers/gpu/drm/amd/display/dc/dml2_0/display_mode_util.c b/drivers/gpu/drm/amd/display/dc/dml2_0/display_mode_util.c
> > > index a8519f547dce..74cb65687a50 100644
> > > --- a/drivers/gpu/drm/amd/display/dc/dml2_0/display_mode_util.c
> > > +++ b/drivers/gpu/drm/amd/display/dc/dml2_0/display_mode_util.c
> > > @@ -412,7 +412,7 @@ void dml_print_mode_support(struct display_mode_lib_st *mode_lib, dml_uint_t j)
> > >  	dml_print("DML: MODE SUPPORT:     Host VM or Immediate Flip Supported        : %s\n", ((mode_lib->ms.cache_display_cfg.plane.HostVMEnable == false && !mode_lib->scratch.dml_core_mode_support_locals.ImmediateFlipRequiredFinal) || mode_lib->ms.support.ImmediateFlipSupportedForState[j]) ? "Supported" : "NOT Supported");
> > >  	dml_print("DML: MODE SUPPORT:     dram clock change support                  : %s\n", mode_lib->scratch.dml_core_mode_support_locals.dram_clock_change_support == true ? "Supported" : "NOT Supported");
> > >  	dml_print("DML: MODE SUPPORT:     f_clock change support                     : %s\n", mode_lib->scratch.dml_core_mode_support_locals.f_clock_change_support == true ? "Supported" : "NOT Supported");
> > > -	dml_print("DML: MODE SUPPORT:     USR Retraining Support                     : %s\n", (!mode_lib->ms.policy.USRRetrainingRequiredFinal || &mode_lib->ms.support.USRRetrainingSupport[j]) ? "Supported" : "NOT Supported");
> > > +	dml_print("DML: MODE SUPPORT:     USR Retraining Support                     : %s\n", (!mode_lib->ms.policy.USRRetrainingRequiredFinal || mode_lib->ms.support.USRRetrainingSupport[j]) ? "Supported" : "NOT Supported");
> > >  	dml_print("DML: MODE SUPPORT: ===============================================\n");
> > >  }
> > >  
> > > -- 
> > > 2.43.0
> > > 
> > > 
> > > 
> > 
> > 
> > 
> > 
> 
> 
> 
> 


