Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797655660;
	b=pzqdagumHQsI4eXKZtNdK8otBwR9Sw4ihi5WfvBTtS5eVk3OvtnSQc1nm8mtW9zVyLxZ
	 SotDVJEORog5woUDwBAtx0lC8C4SwI8C2P2a1LOvxiT9CmV6B5twjM9VxwrkWdy7I4y0i
	 bbvYRLmOBcSS9AWzPgUMAofLErlqi0czTthPW1W5Wy2//frLZPQtYz5j5vCx+wikGhqXC
	 Hz7SCP1UwiW4pg8zNL/VVybeIZeARW3y61xtRaJHO5wrxqs+OtkfDMiSeXzhxaKyvKUVd
	 oj50O0Av2dlWN0sHdBdmFptMigBRr3/S+rBv/DjeYctvayVAowzVQQX4vrtZKWpaOow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797655660;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=Za3HSygFKewD4K4f++rbc+60Ji1BxZxnQ76gYsgv9C0=;
	b=djnHGkVPfG/RDfTvESpHnQHiw2OfLm4cIpw7fGiejzcYiJtYbnJTKNNQwnTHt3fOAqEZ
	 qXNsWJRX/DM+Zz/L6qcmrc1H4yXAUUYNJ65rbs7Al7Iw4gFhcyp3ILb5lbRvIGmTCGTvO
	 vp/acg7TbuNRD0GcTwFD4ikvgXD5bTRkMN/OPw7UvLzNFCIsJ1xYhEP5nGHgzmUladWhA
	 om214BEkTOc7NHAD+G4XWolOeiacGtl9JQwieSxNszhDJbwN8TvaecLQ0ssHxx3ofSqJ6
	 Y9aTYeJ0cWtLfcvP5Q6e48wMzI2Qs9VUJ9PGuTUkPukQL+4XLxA/2h6POrLjaL1qu9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iMOUEOo9;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 993FF606A331
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 04:47:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 993FF606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iMOUEOo9
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4ec2f1f8ebcso1633495f8f.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 20:47:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797655658; x=1798260458; darn=vger.kernel.org;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:references:in-reply-to:message-id:date:subject:cc:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Za3HSygFKewD4K4f++rbc+60Ji1BxZxnQ76gYsgv9C0=;
        b=iMOUEOo9JE5xGyIMlnhGzWzMEs6ZL3SyVLKb1uYWwwfPEGSYIFUw7ssIShPPQlEbL6
         j5iw0YZDzkUfQG5v+9RdkviSs7GGgfnkZJFcubEKW3dUmo97a6ugZdqkCo4ZZnAuiXxe
         hDfjofm2brf8165/nNtzckd7H8QHOoyZZVDWv1J0mD0G66sUMYnPlu2PMfOTGA2hf0Sd
         yFa2Ii84ZHXFijNVJRFUpjvngGsawIl2eC7t/yUIhrkOq6xF9w3r8O7hDFJ7s85p4Et3
         viz/z76np6nxy3Ug/zM2Uuc6pNv5aqef7sHI0PwwwIXzk34GenXa+MNzAFCxu1KIY6LF
         e/kQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797655658; x=1798260458;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:references:in-reply-to:message-id:date:subject:cc:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Za3HSygFKewD4K4f++rbc+60Ji1BxZxnQ76gYsgv9C0=;
        b=L8LcyZAnKGWhEhravCM+E4NjeDOkhW2AZjgzBBJ5lIo4AKd2bHxr+xmS7Seu5eHL0P
         JHPMFFIVpTB3WH8FCXGXQoxVIR7HdY0GXt19QQr4iQc+9LsoFiC/dgFgRWzSz4aNuIzF
         KY/1EO+cy06EyDW1Fi1x8fREFeNRrwj9zVTt0tV+eEyv9I/Xr0gRhP84e9rxGqd6Gjzx
         fDtYRNss7czGiI+r8W1Ih6KMrusr8xpsaEGp5DzI94AIczn5mMj6ZvTwEBfMAhEL8JBE
         XzOLoIqUAf0lKmn/xXi3sEU36XrAOhAOZZd2lSBvqbg5f6Ob4k96rAdYeJtdlI2devnV
         cBzA==
X-Forwarded-Encrypted: i=1; AL+hErHKwS8kKbOS7c7EXs6ob5bXHBroekBCluamAZ3qQynZCM9S+7LUqu02/a4Z6UBpZQpMpZhHHd+IZLa5zO0=@vger.kernel.org
X-Gm-Message-State: AB4q+uH3l7oIjCpOo0u2hAbHYjew+FMuI9bhRTRju3rtgKfOWyZfUJwO
	SgQ1p8KfXbfUYE3gvkH1RkaQOGH9mVr0iF+0Q+53PqIGTm4agg5Mrg3O
X-Gm-Gg: AZFdTZeYD0R3WJYnmYTEq89Rnawe/5BufksvVQ6fdjTdQN+I55SvVwMDIQnSqgNp0Ns
	Kr0tAN/9FSV/ZflJX7uYn2aSMyN0Y7WRBVTiGYk63VJr48aj7/Gij977h5DimQgeelKvj+GMhcH
	lBhvaF6Svos+BgLTAoazTGu5YQxnypBd4KJAE3bewkTtBkGm9wZiBdqAYn8ABc2ZipVOUSP4Usd
	nMXcIYZsji5BXbBGpbjxiA1/PUi0oiQhYPyCGLh++iyOpiwKJvXu/VB1GPh/is35/sva9PZmiHd
	n3ve2VukEGXSbEchCaQajYwVqgUSUULzJCt8uEi+0/BgsENBKmt64GJR/YVCz7O34rjCoADFmzU
	r2ynE6Smccpf2TRuv8GRYbQO1rKPJLmiXYKaz1fMqkcskVphoiCbP8DiTpYAJBKw2vro8dTJ+AC
	EEEaSWQsq8fOVQpqJoYZ/g4UvYWhe+qR6RD9/XcwdxneDT1LDZ3tnaGYm7EW3ltL7vyMq6K/Vi8
	n1G2PKM4AWfVS/NcxH55MlKAD7P9XRk0UtGJPctWI14e+8dlmZU2qq8RFT/7ncZ+d5x7NP8TfW1
	BTa4Obnd7T7Vk0V/49FTfLNdwa+NsiBaGJ01QZCSNNxajteTiLC5
X-Received: by 2002:a5d:5f42:0:b0:4eb:ef33:8ff3 with SMTP id ffacd0b85a97d-4eee1322fdamr848705f8f.16.1797655657765;
        Fri, 18 Dec 2026 20:47:37 -0800 (PST)
Received: from ArchOarora ([95.179.249.152])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee4ceb9f6sm1238612f8f.59.2026.12.18.20.47.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:47:37 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
To: Mark Yacoub <markyacoub@google.com>,
	Louis Chauvet <louis.chauvet@bootlin.com>
Cc: Haneen Mohammed <hamohammed.sa@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Melissa Wen <melissa.srw@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	jose.exposito89@gmail.com,
	Jonathan Corbet <corbet@lwn.net>,
	Harry Wentland <harry.wentland@amd.com>,
	Lucas De Marchi <demarchi@kernel.org>,
	Ville =?utf-8?B?U3lyasOkbMOk?= <ville.syrjala@linux.intel.com>,
	Randy Dunlap <rdunlap@infradead.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Miguel Ojeda <ojeda@kernel.org>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <nick.desaulniers+lkml@gmail.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Kory Maincent <kory.maincent@bootlin.com>,
	sebastian.wick@redhat.com,
	victoria@system76.com,
	thomas.petazzoni@bootlin.com,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org,
	Simona Vetter <simona.vetter@ffwll.ch>,
	llvm@lists.linux.dev,
	=?utf-8?B?Sm9zw6kgRXhww7NzaXRv?= <jose.exposito@redhat.com>
Subject: Re: [PATCH v8 00/42] VKMS: Fix ConfigFS and introduce multiple configFS attributes
Date: Sat, 19 Dec 2026 05:47:21 +0100
Message-ID: <ayYItNsuTvvbVrTa@Oarora>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CAC0gqY5bBbv3drBRraNSBwOpbm7QT2XR-mOz_O8hOaeFqu7JnQ@mail.gmail.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <CAC0gqY5bBbv3drBRraNSBwOpbm7QT2XR-mOz_O8hOaeFqu7JnQ@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

Hi Mark, Louis,

On Fri, Dec 18, 2026 at 11:14:50AM -0800, Mark Yacoub wrote:
> Hi Louis,
> 
> On Fri, Dec 18, 2026 at 19:27:49 +0100 Louis Chauvet
> <louis.chauvet@bootlin.com> wrote:
> > This iteration adds a series of configfs fixes. Two or three weeks of
> > locking, RCU, mutex and refcounting work later, I am no longer sure the
> > current approach is the simplest one and I am questioning my sanity.
> >
> > Can someone take a look and tell me if there could be an easier solution?
> 
> We rely heavily on VKMS ConfigFS for Android Cuttlefish display testing, so
> we went through all 42 patches in detail. To answer your cover-letter
> question directly: yes, I think there is a much simpler model that avoids
> the RCU/kref/dev_lock tangle altogether.
> 

I agree with this diagnosis. ConfigFS and drm_device hold independent lifetimes over one shared vkms_config: ConfigFS can delete or modify entries while the device runs, and the DRM side keeps pointers into memory owned by the other lifetime. RCU, kref and dev_lock are consequences of this missing ownership rule, not independent requirements.

> Right now, the complexity comes from sharing a single mutable vkms_config
> across two different lifetimes (ConfigFS until rmdir, vs. drm_device until
> the last userspace fd closes) and storing per-device pointers (->plane,
> ->crtc, ->encoder, ->connector, config->dev) back inside vkms_config.
> Because DRM callbacks read the live config, config->lock ended up inside
> mode_config.mutex, which forced dev_lock, RCU for debugfs, three separate
> krefs, unlinked, and rcu_barrier().
> 
> If we instead snapshot on enable and push runtime updates one way:
> 
> 1. Under one ConfigFS mutex, vkms_create() copies what the running device
>    needs (status, type, a drm_edid_alloc() copy, etc.) into drmm-managed
>    DRM objects (vkms_connector, etc.). After creation, nothing on the DRM
>    side points back into vkms_config, and temporary ->plane/->crtc/
>    ->encoder pointers stay local to vkms_output_init().
> 2. Runtime-mutable attributes (status, edid, edid_enabled) update
>    vkms_config under the ConfigFS mutex, then (if enabled) take
>    dev->mode_config.mutex to copy the new value into vkms_connector, drop
>    the locks, and trigger drm_kms_helper_hotplug_event(). detect() and
>    get_modes() already run under mode_config.mutex, so they need no extra
>    locking.
> 3. Dynamic connectors use DRM's own drm_connector_get()/put() for lifetime
>    (no vkms_config_connector kref).
> 4. Teardown calls drm_dev_unplug() under the ConfigFS mutex and clears
>    config->dev = NULL. Debugfs dumps the device-owned snapshot, never the
>    live ConfigFS struct.
> 
> That leaves a single lock edge (configfs_mutex -> mode_config.mutex) that
> is never reversed, and drops dev_lock, RCU lists, all three krefs,
> unlinked, the encoder snapshot, and rcu_barrier().
>

The snapshot model does not separate the two lifetimes: it keeps two mutable copies of the same state, vkms_config and the DRM objects, synchronized through a write-through path that takes the ConfigFS mutex, then mode_config.mutex, copies the value and triggers hotplug. The DRM back-pointers into vkms_config are gone, but config->dev still points from ConfigFS into the device, rmdir still overlaps an open fd, and the cross-layer lock order remains. This significantly increases the complexity of VKMS.

I'd like us to start by laying the foundation for VKMS: separate the ConfigFS lifetime from the drm_device lifetime. The device owns its runtime state, ConfigFS only builds the configuration, and ownership is handed over once at the enable boundary.

> For splitting the next revision, a 4-part split would make review much
> faster:
>   1. Core DRM helpers (patches 04-11, with the drm_client rotation fix
>      and zpos comparator overflow fix).
>   2. Snapshot-based ConfigFS locking and teardown (replacing 01-03,
>      12-13).
>   3. Static plane and connector ConfigFS attributes (patches 15-36).
>   4. Dynamic connectors and MST PATH (patches 37, 39-42; see the race
>      note on patch 38 about dropping live encoder attach/detach).
> 
> Note that v8 changes a couple of ConfigFS behaviors we will also need to
> adapt userspace for (incremental "+XXXX"/"-*" writes to supported_formats
> and requiring edid_enabled=1 before edid takes effect).
> 
> I gave Reviewed-by on the 6 patches that look ready now (05, 06, 07, 08,
> 11, 31) and left concrete comments on each remaining patch. One disclosure:
> this review was done by static code inspection and checkpatch.pl without a
> live kernel build or KUnit boot yet. Happy to test the split series on
> Cuttlefish once the snapshot and colorspace/EDID fixes are in.
> 
> Thanks,
> Mark

Thanks,
Oarora
