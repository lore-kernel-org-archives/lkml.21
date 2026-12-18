Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797615425;
	b=lJlJLsVuFv5XMPdX9fSBGHBSamTFGV4MbOvDajxhBppTqUj4Vf+6leOnYDJfEa6Ycm1Q
	 E1Qv8EqJKIk4kMWHVH3ouVtvzw6pZxEEfcEXgjjQcIrwrjDK3ZhEPjAW4j2hDauQXWEuR
	 MPglKRs6gaB1hBgsBPYtGz2dmyIED9tkkdG8TphVFi1/NFydDa1iWvkJIrhl/s7AINwIn
	 N4J+73OJDBrl4PYRqqJ2cY0UoPJ3rBNyoCsDSQ3GZRjIwKiRGVA0K7EcOkKWFeArRcnwd
	 OxZTXGG+9aDUxcPSvt8v8wUrRpD9EiAn3WxXUGVLY57jdRKDR6j7X701epmazLTzT5Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797615425;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=xFwkJDiOSAz1gVENAhTr1ZFgD7zV9X6Kkab3LIjZ+1A=;
	b=mmbVDNoveFJRmMrMznQQNIoys2yeYzM7Ah86WEgBbX3uvx1VjSgxBS30MYipNOPIQE6d
	 Og85pdrvhDEXTRXM9zYPD9g0FpucHww5auhOvDPB3emQiNFeAOGxAlbs4yLEvk0UlNey1
	 HUDQZK3+lBCZbu73u0WvF5d/Yz5icH11ZJKklsUWI7Kt4K3dDYklvFYVtbGOMAYAi2d88
	 jIPSdIbXZsHoHNUQkHusN8FtG/QcW2aavrft6Mp7e2KQ1iKhsfxIKxDgcR0OLxwhd0skB
	 2BecemySsJaMmHfA+m56es4rbLHGw4cpzC8E44BunEknvJs27vpKJzLePHFEN2N3btg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RXza9y0g;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0506606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 17:37:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0506606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RXza9y0g
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c526cd606f0so341660866b.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:37:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797615423; cv=none;
        d=google.com; s=arc-20260327;
        b=bMHSQtVWRHr/Q9lAHau7gG5GFXjDjBuOfcsWHQb+dgGIuc/akVZ/RUq0RqI/wfy1sl
         nTv+4SE8E/5uoNmfnhrmXq0M2kaY2OFYfrnwzuGQb+xv1md0R4D9C2bRRYn6Y+VmU1cD
         b4DtSeQPuEAgf9imLVJBT2nuZ8FKIW+kQQSlVxWedUY3Rtm4yi1iEWgXkdtd4RXg+VN+
         pxWHgPOLGNpxJ+nmaI/XOmwzGIZoLu13RqkHPwHpEWJucB78f+HATKuLwPd07keiHv2v
         eKxwpaiGwsp80QPuzXnVHiiYQK6E9NaxdS/dzMIjFTM9eZa/tKuxefDDqTQPEW3SDd2S
         k9sg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=xFwkJDiOSAz1gVENAhTr1ZFgD7zV9X6Kkab3LIjZ+1A=;
        fh=VhHm/Vw+ApLUu0qCBu/Z9x5CWddOwvZOaQ8ElyLe/xs=;
        b=AUTEhjp8oIYz4jVX2g4asBxzhDBxvvqmEmarzrYukYLy/T0iupVt8OgTrICSbeVPuc
         ZbGe5oI0hxZgC9QceK6t8x/4gPv3GZe/cwyRiqbWHvF37Y87zcOE0svIWJUetPZAzQz+
         DPAeKPPCzYZ3Hq6lq9BXTL5FL0cqRa1lki5rNuSIN6eaUJwI59DapPqMEeou5aTFqjcs
         5IC5gpwJe6TkInPayJ4L/GRkFujR4HdtlAmRIn3iC2acOdOf8Gju2aKpgRLudLVGlqXF
         ol9FZrjRNVPRH/pNCJkucZLjBcaFPy3dE7jVfq8nr0XBX1GIV9E0Xu4enqtzujAqbNg7
         CW5Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797615423; x=1798220223; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xFwkJDiOSAz1gVENAhTr1ZFgD7zV9X6Kkab3LIjZ+1A=;
        b=RXza9y0g+lLOJHSsTEZa94+MgdMH2GHtY+cjuDtQ5X6tYsqVbA8aMb/abvT9QgeuqG
         UuSGVK5K4D7awTpSR3D4FFEjuRVwtURtBe0/RY/cDcFsXWL8auWLI6+MhFn7hd3NvHFz
         3c7iJXuetJzJ573cTu+L2BwJkyEkp1Af6OVE9PCEBfI2Hessnr/5dd+hubXCiUEluhx/
         gcmizlHxqDjHlOlG5K8ENMYCbb/sFndGZypegaCwJHGB7X9A09uKT7hO4IpUwROfUSKy
         9uDJQHGIUq//8DIRn9mhpzUlOluHJYNVZCTzlVu1hrp+dXVkgrFEkjVDQ77Kt9xBLN0c
         ObGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797615423; x=1798220223;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xFwkJDiOSAz1gVENAhTr1ZFgD7zV9X6Kkab3LIjZ+1A=;
        b=RIFAbPxVfPYwR5ZHA1wgXcOK7oQg1EyCzjuO+VuUVAgDh6nwcoSF9MdqGSaqFWYZrb
         6rdL/+66LMs2b/2r+VMr7n9VdkHj1CcRt9d2M3/3WsvtKHS3VEqZtp9HRFUnzDzuJKY3
         PKWeoe/wgeMNfeR3kwJUKCbgFxNif6lCfuWl34MzRduZHAwmQyUeuZDjwK+jtdRmYeC4
         5EF2IGnbp+YnZ9ygAWNnI5Z9OhARprZD3nvTGGZIeCYFCZcnyqU/bFLAp/gqluAbVcsX
         u3L9pW/FJqrJ5fMTApszAC3AwuWfOCr0yLAsN6Tm3Z09mpfIf4wYciV1twx1EKeus9kg
         swHw==
X-Forwarded-Encrypted: i=1; AL+hErGd3iTvz4EebxivUN6ruDCzfrX5BGX59p4sSAXM9aaGZAoPdFniOCBxjclRv1/z4kuZYPLkSnBKboFb7dY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGGaZgaU/I7dF7575146A2ua+lnwZ8dQ0mFqQ43fCHIagGJFWux
	6jLDp68JJW6zdGvhOuML9En79kTcx4qHt8e+apfKvbrjnIR4aMmFij+u8tHKnlRVzY/lfgLYM9g
	XTYn+RlELDInVMIXwcxjrS1tQPkdlt2Y=
X-Gm-Gg: AZFdTZe2cn4lec+eu9hS5EvFGkRGpIuyQtiC21/L7WDDjbUDNzK3NKuFqPHUAop/Gae
	DBZH5K3C7bfgmpQn4LrAtYDoBpLYylKK7ib2Q+5oDEyV2mgZnZP9j4juOShTPdHTcPGroMuzDKu
	WsvU5hkbotlAlOmK4qLgeGMavh1HTfQYUmX6rf7bjxCyHqU+p+B8K7dpY7d2TqcgbO36+CXiCSK
	k2gF/vszG1tOHUHUkbfC200bRNAaIgpQFwzJP6L2vVcgMw6X4RGcFQ24zdvBcflxJRn6v8KpNK3
	srVihMwERxyVDBnF+RLvays1b7w/+cVaZVWAhibog26TkXbIljTK53uGe2A36le2TcwgoKM3c3I
	OyVTeQc6gl1CEZwOfeQhTLgK8yBOk7EUk2nFpRWKd0lhfRm2jm6xcSVnqrJ3Pi+GXoMvmwqXzpB
	LyHgFZPTLQXDlS
X-Received: by 2002:a17:907:3d8c:b0:c53:6d61:66a4 with SMTP id
 a640c23a62f3a-c56a36fe8e1mr519261266b.39.1797615423209; Fri, 18 Dec 2026
 09:37:03 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Serhii Pylypchuk <sergiydjan@gmail.com>
Date: Fri, 18 Dec 2026 18:36:50 +0100
X-Gm-Features: Aa3M54oiZ2mGlMvV_qprES_4wwnxCjwBPmwHdBHmHueMEmv-a6nyMyFCrl5W0sg
Message-ID: <CAM6ZSYz21AxDSO5_vFDi=JFoaXTdwsWwPnPT+R=G9dbvJD=CWQ@mail.gmail.com>
Subject: [BUG] misc: ibmvmc: copy_from_user() called under spin_lock_irqsave()
 in ibmvmc_write()
To: Brad Warrum <bwarrum@linux.ibm.com>, Ritu Agarwal <rituagar@linux.ibm.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Arnd Bergmann <arnd@arndb.de>, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Sorry if it is a duplicate, the first email was filtered out :-(

Hi,

While auditing drivers/misc/ibmvmc.c on mainline (commit 93204efc9), I
noticed that ibmvmc_write() acquires spin_lock_irqsave(&hmc->lock, flags)
at line 1062 and holds it until out: at line 1142, while calling
copy_from_user() and mark_inode_dirty() inside the critical section:

  drivers/misc/ibmvmc.c:1062:
      spin_lock_irqsave(&hmc->lock, flags);
      ...
  drivers/misc/ibmvmc.c:1112-1128:
      while (c > 0) {
          bytes = min_t(size_t, c, vmc_buffer->size);

          bytes -= copy_from_user(buf, p, bytes);
          if (!bytes) {
              ret = -EFAULT;
              goto out;
          }
          c -= bytes;
          p += bytes;
      }
      if (p == buffer)
          goto out;

      inode = file_inode(file);
      inode_set_mtime_to_ts(inode, inode_set_ctime_current(inode));
      mark_inode_dirty(inode);
      ...
  drivers/misc/ibmvmc.c:1142:
      spin_unlock_irqrestore(&hmc->lock, flags);

Two issues in this path:

1. copy_from_user() may fault and sleep, which is invalid while holding
   hmc->lock with interrupts disabled ("BUG: sleeping function called
   from invalid context" / deadlock). mark_inode_dirty() is also called
   under the same spinlock.
2. Inside the while (c > 0) loop, `buf` is never incremented by `bytes`.
   If copy_from_user() makes partial progress or copies multiple chunks,
   the next iteration overwrites `buf` starting at offset 0.

Suggested direction: copy user data into a kernel buffer before taking
hmc->lock (or drop/reacquire hmc->lock around copy_from_user() while
keeping vmc_buffer reserved), move mark_inode_dirty() outside the lock,
and advance `buf += bytes` in the loop.

(Found via a local static analysis tool; not tested on hardware.)

Best regards,
Serhii Pylypchuk
