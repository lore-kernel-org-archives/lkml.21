Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.75.44.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797865485;
	b=2GoD1VYJVYWgnxlffZEI8LdK0Ml5dTQFYCEaO5/CQqFpbZDTfOeoafXN54UsxlxkSJ38
	 8aRXV4PSy60jqEXIyOfYcCVHzSlo6+vnFy2rpvCWwVtlOlmygrBcRK07LmVe+oJR7MEYN
	 oiR8qvEf2iUDRjSEmJih9Lg2EiZIG4mdznQgNriCaElCm1sX8EkemrajQ6Ab5AqFh5yLb
	 NtdBr4xpkVNZwesOZngaEI+AYxLoZZ0J9brVK/tA2tsSlWMUuRd0aM9St3ceSi2FV2hqy
	 llv0ZbzcmvflNPUc/08Pk43ZSiHHFDCbdfzxWjN5GfUrAOuLm6mthcaU2dNy4H+MoOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797865485;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=zaLUKBiVi9A4Hc8nPw5w4+3Sx9lxFVfHAyuVsOIxVBo=;
	b=5VoIxGEWaRu8UGRYYXx8r6KZOFc7jH9kK1yfMRZI8030X3c7X9as+FVuTlWO47AGejxg
	 IYawIoS50/YifqMc/CJj8auXruwH9geWW0nCd27Kwe6wu9QxcoQrw2HinDUJWM7ZwDH2+
	 RHXBN43VnN+gZXwN1nkuSZ0HDeoUMEgz6x8au8/j4yMgqRFRiMTjI/k24mlXHOD+b+YfG
	 T0fHNeYuqhDT21ZI5HrTXU8yxP/wkDVxjxG7hAODLH1oASKrMb8VFET1TWF1xHPn2x0Cg
	 Y4X1X1MtcAjzyulbiZkWOX/Bu5YD8jIsDFytF5piw81KNtRQWcdFTiCRO4C9YRXaF9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=osPhhUy1;
	arc=none smtp.remote-ip=13.75.44.102
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [13.75.44.102])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E4C11606A31A;
	Mon, 21 Dec 2026 15:04:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4C11606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=osPhhUy1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	MIME-Version; bh=zaLUKBiVi9A4Hc8nPw5w4+3Sx9lxFVfHAyuVsOIxVBo=;
	b=osPhhUy1jn1Z4geeu6RIpg5Z71d5i4YmO8ShXKDWu42aKsBqQ0kJWNsWcFomxb
	7LRsKVDSQPEwjohYK7/q2VpBxjnNxr9lG08ADS8n8v3jCcC3gkZfrgymz+jHUWsQ
	Xv6eTMRbCUjHiQgLWYIHYXCqa92vuXCY4a21CXrfvwo/g=
Received: from whu.edu.cn (unknown [10.1.14.9])
	by app1 (Coremail) with UTF8SMTP id Bg4BCgDn2CAGQClrW9G+AA--.63332S2;
	Mon, 21 Dec 2026 23:04:38 +0800 (CST)
Received: from [127.0.0.1] (unknown [111.183.82.25])
	by mtasvr (Coremail) with SMTP id _____wB359gDQClrQOkxAQ--.16966S2;
	Mon, 21 Dec 2026 23:04:36 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject:
 [BUG] net: dsa: mv88e6xxx: ppu_mutex/reg_lock inversion in PPU teardown
Date: Mon, 21 Dec 2026 23:04:36 +0800
Message-ID: <179786547600.243262.2625670567802625851@whu.edu.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:Bg4BCgDn2CAGQClrW9G+AA--.63332S2
Authentication-Results: app1; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoWxXrykuF4DAryDWFW7Jw1fZwb_yoW7Gr4kp3
	sIg3s2grnrtF1kArsrJw18XF15ur4jgF4DAryfJFs5Ja4UAr9rZa1UJrWF9FW5Ja4kAr12
	vF4UXa43JayYqr7anT9S1TB71UUUUj7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBab7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26w1j6s0DM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK
	6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_GcCE3s1ln4kS14v26r
	126r1DM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI
	12xvs2x26I8E6xACxx1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6x8ErcxFaVAv8VW8Cw
	Am72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc7CjxVAaw2AFwI0_JF0_Jw1lc2xS
	Y4AK6svPMxAIw28IcxkI7VAKI48JMxAIw28IcVCjz48v1sIEY20_GF4l4I8I3I0E4IkC6x
	0Yz7v_Jr0_Gr1l4IxYO2xFxVAFwI0_Jrv_JF1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s02
	6x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0x
	vE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE
	42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWxJVW8Jr1lIxAIcVC2z280aV
	CY1x0267AKxVW8Jr0_Cr1UYxBIdaVFxhVjvjDU0xZFpf9x07jJxhJUUUUU=
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAgcICGsn9bQ-pwAAsQ

Hi,

During source inspection of Linux v7.4-rc4 (7cd8495c0f16), I noticed a
lock-ordering inversion in drivers/net/dsa/mv88e6xxx/ involving
chip->ppu_mutex, chip->reg_lock, and cancel_work_sync(&chip->ppu_work).

I am sending this as a bug report rather than a patch because whether the
cycle can trigger at runtime depends on teardown quiescing guarantees
between mv88e6xxx_unregister_switch() and mv88e6xxx_phy_destroy(), and
on the intended locking protocol for PPU state destruction.

1. Lock order A: chip->ppu_mutex -> cancel_work_sync -> chip->reg_lock
----------------------------------------------------------------------
On teardown (and on probe error paths), mv88e6xxx_phy_ppu_state_destroy()
holds chip->ppu_mutex across timer_delete_sync() and cancel_work_sync():

  mv88e6xxx_remove() (drivers/net/dsa/mv88e6xxx/chip.c:7534, :7557)
      (or probe error path at chip.c:7526)
  -> mv88e6xxx_phy_destroy() (drivers/net/dsa/mv88e6xxx/phy.c:272)
    -> mv88e6xxx_phy_ppu_state_destroy() (phy.c:230, :275)
      -> mutex_lock(&chip->ppu_mutex) (phy.c:232)
      -> timer_delete_sync(&chip->ppu_timer) (phy.c:233)
      -> cancel_work_sync(&chip->ppu_work) (phy.c:234)

Meanwhile, chip->ppu_work runs mv88e6xxx_phy_ppu_reenable_work(), which
acquires chip->reg_lock before attempting mutex_trylock(&chip->ppu_mutex):

  mv88e6xxx_phy_ppu_reenable_work() (phy.c:166)
  -> mv88e6xxx_reg_lock(chip) (phy.c:172;
      drivers/net/dsa/mv88e6xxx/chip.h:879)
  -> mutex_trylock(&chip->ppu_mutex) (phy.c:174)

2. Lock order B: chip->reg_lock -> chip->ppu_mutex
--------------------------------------------------
In normal switch and PHY operations, callers acquire chip->reg_lock
first and then chip->ppu_mutex inside mv88e6xxx_phy_ppu_access_get():

  Example 1 (ethtool register dump on families with 6352 serdes):
  mv88e6xxx_get_regs() (chip.c:1487)
  -> mv88e6xxx_reg_lock(chip) (chip.c:1500)
  -> mv88e6352_serdes_get_regs() (chip.c:1510;
      drivers/net/dsa/mv88e6xxx/serdes.c:225)
    -> mv88e6352_serdes_read() (serdes.c:20, :238)
      -> mv88e6xxx_phy_page_read() (phy.c:111; serdes.c:23)
        -> mv88e6xxx_phy_read() (phy.c:28, :120/:122/:123)
          -> mv88e6185_phy_ppu_read() (phy.c:238, :40)
            -> mv88e6xxx_phy_ppu_access_get() (phy.c:190, :243)
              -> mutex_lock(&chip->ppu_mutex) (phy.c:194)

  Example 2 (internal MDIO bus read/write):
  mv88e6xxx_mdio_read() / mv88e6xxx_mdio_write() (chip.c:3766, :3810)
  -> mv88e6xxx_reg_lock(chip) (chip.c:3777, :3819)
  -> mv88e6185_phy_ppu_read() / mv88e6185_phy_ppu_write()
    -> mv88e6xxx_phy_ppu_access_get() -> mutex_lock(&chip->ppu_mutex)

3. Why mutex_trylock() does not prevent the cycle
-------------------------------------------------
Even though mv88e6xxx_phy_ppu_reenable_work() uses
mutex_trylock(&chip->ppu_mutex) at phy.c:174, it must still acquire
chip->reg_lock at phy.c:172 before reaching the trylock:

- Thread 1 (mv88e6xxx_phy_ppu_state_destroy) holds chip->ppu_mutex and
  blocks in cancel_work_sync(&chip->ppu_work) waiting for Thread 2.
- Thread 2 (mv88e6xxx_phy_ppu_reenable_work) waits for chip->reg_lock
  at phy.c:172.
- Thread 3 (any concurrent caller holding chip->reg_lock and calling
  mv88e6xxx_phy_ppu_access_get) waits for chip->ppu_mutex at phy.c:194.

In mv88e6xxx_remove() (chip.c:7544-7557), mv88e6xxx_unregister_switch()
unregisters DSA and internal MDIO buses and IRQs are freed before
mv88e6xxx_phy_destroy(). However, lockdep will still report the static
lock-ordering inversion between ppu_mutex -> ppu_work -> reg_lock and
reg_lock -> ppu_mutex, and any path that can still reach reg_lock ->
ppu_mutex concurrently with mv88e6xxx_phy_destroy() (including probe error
cleanup paths after partial setup) would deadlock.

4. Possible fix directions
--------------------------
1) Do not hold chip->ppu_mutex across timer_delete_sync() and
   cancel_work_sync() in mv88e6xxx_phy_ppu_state_destroy(): if all PPU
   callers have already been quiesced before mv88e6xxx_phy_destroy(),
   drop ppu_mutex in destroy (or set a destroyed flag under ppu_mutex so
   mv88e6xxx_phy_ppu_access_put() will not re-arm ppu_timer, unlock
   ppu_mutex, and then call timer_delete_sync() + cancel_work_sync()).
2) Alternatively, if locking in mv88e6xxx_phy_ppu_state_destroy() is
   needed against late callers, acquire chip->reg_lock outside
   chip->ppu_mutex (or release ppu_mutex before cancel_work_sync()) so
   the established reg_lock -> ppu_mutex hierarchy is never inverted.

I have not reproduced this on hardware; it was found by code
inspection against v7.4-rc4. Any feedback on whether
mv88e6xxx_phy_ppu_state_destroy() can safely drop ppu_mutex before
cancelling the timer and work item would be appreciated.

Thanks.

